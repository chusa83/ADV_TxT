"""Prepara los efectos del juego con samples del kit de Laniakea.
Uso: python efectos.py <carpeta WAV del kit> <salida>. Necesita numpy, scipy, soundfile y ffmpeg."""
import sys, glob, os, subprocess, numpy as np, soundfile as sf
from scipy.signal import butter, sosfilt, resample_poly
kit, out = sys.argv[1:3]; SR = 44100

# nombre: (volumen en dB de los 100 ms más fuertes, corte de agudos en Hz, [(sample, inicio, duración, ganancia dB, tono)])
EFECTOS = {
    "disparo":  (-27, 5000, [("FX_02_100BPM", 0, .22, 0, .95)]),   # .95 lo baja a Mi, la tonalidad de Nova
    "verso":    (-23, 7000, [("FX_09_100BPM", .28, .7, 0, 1)]),
    "estrofa":  (-19, 6000, [("FX_06_87BPM", 0, 1.5, 0, 1)]),
    "colision": (-14, 4000, [("Kick_03", 0, .35, 0, 1), ("FX_01_100BPM", 0, 1.0, -4, .8)]),
    "muerte":   (-18, 3000, [("FX_10_100BPM", 0, 6.0, 0, .8)]),
    "oleada":   (-26, 5000, [("FX_04_100BPM", .9, 4.0, 0, 1)]),
    "pasar":    (-36, 6000, [("Perc_12", 0, .12, 0, 1)]),
    "pulsar":   (-26, 6000, [("Perc_21", 0, .35, 0, 1)]),
}
for nombre, (nivel, corte, partes) in EFECTOS.items():
    mezcla = np.zeros((10*SR, 2)); fin = 0
    for sample, ini, dur, gan, tono in partes:
        x, s = sf.read(glob.glob(f"{kit}/**/LSDC_{sample}.wav", recursive=True)[0], always_2d=True); assert s == SR
        x = np.repeat(x, 2, 1) if x.shape[1] == 1 else x
        x = x[int(ini*SR):int((ini+dur)*SR)].copy()
        if ini: x[:200] *= np.linspace(0, 1, 200)[:, None]
        n = int(len(x)*.4); x[-n:] *= np.linspace(1, 0, n)[:, None]**2   # sin corte brusco al final
        if tono != 1: x = resample_poly(x, 100, round(100*tono), axis=0)
        mezcla[:len(x)] += x*10**(gan/20); fin = max(fin, len(x))
    y = sosfilt(butter(2, corte, "low", fs=SR, output="sos"), mezcla[:fin], axis=0)
    v = SR//10; e = np.convolve((y**2).mean(1), np.ones(v)/v)
    y *= 10**(nivel/20)/np.sqrt(e.max()); pico = abs(y).max()
    if pico > .9: y *= .9/pico
    y = np.clip(y, -1, 1); sf.write(f"{out}/{nombre}.wav", y, SR, "PCM_16")
    print(f"{nombre:9s} {fin/SR:.2f}s pico {20*np.log10(abs(y).max()):.1f} dB")
