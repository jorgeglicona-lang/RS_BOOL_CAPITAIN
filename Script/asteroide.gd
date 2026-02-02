extends Area2D

var velocidad = GameData.velocidad_asteroide
var rotacion_velocidad = randf_range(-3, 3)

func _process(delta):
	position.y += velocidad * delta
	rotation += rotacion_velocidad * delta
	if position.y > 1350:
		queue_free()

# --- ZONA DE CHOQUES ---

# 1. Cuando choca con otra AREA (como la Bala)
func _on_area_entered(area):
	# Preguntamos: "¿Eres una bala?"
	if area.is_in_group("balas"):
		get_parent().sumar_puntos()
		area.queue_free() # Destruye la bala
		queue_free()      # Destruye el asteroide

# 2. Cuando choca con un CUERPO (como el Jugador)
func _on_body_entered(body):
	if body.is_in_group("jugador"):
		# Llamamos a la función nueva que creamos en el Mundo
		get_parent().fin_del_juego()
		
		# (Opcional) Puedes hacer invisible la nave para simular que explotó
		body.visible = false
