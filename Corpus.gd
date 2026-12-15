extends Node
# Carga las estrofas y su bibliografía desde el CSV.
# Columnas: texto, autor, titulo, obra, anio, traduccion.
# En "texto", " / " separa los versos. Cada verso es un fragmento al romper la estrofa.

const RUTA = "res://assets/Asteroides/textos/estrofas.csv"

var estrofas = []

func _ready():
	var archivo = FileAccess.open(RUTA, FileAccess.READ)
	var columnas = archivo.get_csv_line()
	while not archivo.eof_reached():
		var fila = archivo.get_csv_line()
		if fila.size() < columnas.size():
			continue
		var estrofa = {}
		for i in columnas.size():
			estrofa[columnas[i]] = fila[i].strip_edges()
		estrofa["versos"] = estrofa["texto"].split(" / ")
		estrofas.append(estrofa)

func referencia(estrofa):
	# Ejemplo: Alejandra Pizarnik. «Formas». Los trabajos y las noches, 1965.
	var partes = [estrofa["autor"]]
	if estrofa["titulo"] != "":
		partes.append("«%s»" % estrofa["titulo"])
	var obra = estrofa["obra"]
	if estrofa["anio"] != "":
		obra = (obra + ", " if obra != "" else "") + estrofa["anio"]
	if obra != "":
		partes.append(obra)
	if estrofa["traduccion"] != "":
		partes.append("Trad. " + estrofa["traduccion"])
	return ". ".join(partes) + "."
