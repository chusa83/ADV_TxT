shader_type canvas_item;
// El fondo original es un mosaico de 800x600: se desliza despacio y cada estrella titila.
// TIME vuelve a 0 cada 3600 s; con estas velocidades y PERIODO, ese salto coincide y no se nota.

const ivec2 MOSAICO = ivec2(800, 600);
const vec2 DERIVA = vec2(6.0, 2.0);  // píxeles por segundo
const float PERIODO = 5.0;           // segundos de cada parpadeo
const float BRILLO_MINIMO = 0.35;
const vec3 CIELO = vec3(0.0235, 0.0275, 0.0667);

uniform float intensidad = 1.0;      // brillo general de las estrellas; en la partida es menor

void fragment() {
	ivec2 p = ivec2(floor(UV / TEXTURE_PIXEL_SIZE) + floor(DERIVA * TIME)) % MOSAICO;
	vec3 original = texelFetch(TEXTURE, p, 0).rgb;
	// La fase cambia poco dentro de una estrella y mucho entre estrellas vecinas.
	float fase = sin(float(p.x) * 0.031) * 5.0 + sin(float(p.y) * 0.043) * 5.0;
	float brillo = mix(BRILLO_MINIMO, 1.0, 0.5 + 0.5 * sin(TAU * TIME / PERIODO + fase));
	COLOR = vec4(mix(CIELO, original, brillo * intensidad), 1.0);
}
