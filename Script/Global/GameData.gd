extends Node

var monedas = 0
var puntaje_record = 0
# --- NUEVA VARIABLE ---
var puntos_partida = 0 # Aquí guardaremos el puntaje antes de morir
# ----------------------
# ... (resto de tu código de guardado) ...
# La ruta donde se guardará el archivo en el celular (user:// es una carpeta segura)
var ruta_guardado = "user://datos_juego.save"

var velocidad_asteroide = 200  # Velocidad inicial

# Función para reiniciar la dificultad al empezar nueva partida
func reiniciar_dificultad():
	velocidad_asteroide = 200

func _ready():
	# Al arrancar el juego, intentamos cargar los datos si existen
	cargar_datos()

func guardar_datos():
	var archivo = FileAccess.open(ruta_guardado, FileAccess.WRITE)
	# Guardamos los datos como un diccionario (clave: valor)
	var datos = {
		"monedas": monedas,
		"record": puntaje_record
	}
	# Convertimos el diccionario a texto JSON y lo guardamos
	archivo.store_line(JSON.stringify(datos))
	print("Datos guardados: ", datos)

func cargar_datos():
	if not FileAccess.file_exists(ruta_guardado):
		print("No hay archivo de guardado, empezamos desde cero.")
		return # No hacemos nada si no hay archivo

	var archivo = FileAccess.open(ruta_guardado, FileAccess.READ)
	while archivo.get_position() < archivo.get_length():
		var linea_json = archivo.get_line()
		var json = JSON.new()
		var resultado = json.parse(linea_json)
		
		if resultado == OK:
			var datos = json.get_data()
			# Recuperamos los valores
			monedas = datos["monedas"]
			if "record" in datos:
				puntaje_record = datos["record"]
			print("Datos cargados correctamente")
# Función para borrar todo el progreso (Reset)
func borrar_progreso():
	monedas = 0
	puntaje_record = 0
	
	# Importante: Guardamos estos ceros en el archivo para sobrescribir los datos viejos
	guardar_datos()
	print("¡Datos borrados! Volviste a la pobreza.")
