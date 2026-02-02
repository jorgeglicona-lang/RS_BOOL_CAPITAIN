extends Control

func _ready():
	# El código de mostrar puntos sigue igual...
	$VBoxContainer/LabelPuntaje.text = "Puntos: " + str(GameData.puntos_partida)

func _on_boton_reintentar_pressed():
	# IMPORTANTE: Despausar antes de recargar
	get_tree().paused = false
	get_tree().reload_current_scene() # Truco: reload recarga la escena actual (Mundo)

func _on_boton_menu_pressed():
	# IMPORTANTE: Despausar antes de irnos
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scene/Interfaz/menu.tscn")
