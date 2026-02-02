extends Control

func _ready():
	# Al abrir el menú, mostramos las monedas que tenemos guardadas
	$HBoxContainer/LabelMonedas.text = "Stars: " + str(GameData.monedas)
# 1. Función para iniciar el juego
func _on_button_jugar_pressed() -> void:
	get_tree().change_scene_to_file("res://Scene/mundo.tscn")

# 2. Función para repetir el video (Loop)
func _on_video_finished():
	$VideoStreamPlayer.play()
	
func _input(event):
	# 1. Primero preguntamos: ¿Este evento es una tecla presionada?
	if event is InputEventKey and event.pressed:
		
		# 2. Si SÍ es una tecla, entonces revisamos cuál es
		if event.keycode == KEY_R:
			GameData.borrar_progreso()
			
			# Actualizamos el texto si existe
			if has_node("HBoxContainer/LabelMonedas"):
				# Cambia "LabelMonedas" por el nombre real de tu nodo Label
				# Asegúrate de que la ruta sea correcta, o usa $Label si es hijo directo
				$HBoxContainer/LabelMonedas.text = "Stars: 0"
