extends Node2D

# Cargamos la escena del asteroide
var escena_asteroide = preload("res://Scene/asteroide.tscn")

func crear_asteroide():
	# 1. Crear una copia
	var roca = escena_asteroide.instantiate()
	
	# 2. Elegir una posición X al azar (entre 50 y 670)
	# La posición Y será -100 (arriba, fuera de la pantalla)
	roca.position = Vector2(randf_range(50, 670), -100)
	
	# 3. Añadirlo al Mundo
	get_parent().add_child(roca)
