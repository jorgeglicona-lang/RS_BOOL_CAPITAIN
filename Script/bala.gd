extends Area2D

var velocidad = 1000

func _process(delta):
	# Mueve la bala hacia arriba (en Godot, arriba es Y negativo)
	position.y -= velocidad * delta

	# Si se sale de la pantalla por arriba (Y < -50), se autodestruye
	if position.y < -50:
		queue_free()
