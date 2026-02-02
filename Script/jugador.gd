extends CharacterBody2D

# Cargamos la escena de la bala en la memoria para usarla luego
var escena_bala = preload("res://Scene/bala.tscn")

func _physics_process(_delta):
	# --- MOVIMIENTO (Ya lo tenías) ---
	var destino_x = get_global_mouse_position().x
	global_position.x = lerp(global_position.x, destino_x, 0.2)
	global_position.x = clamp(global_position.x, 40, 680)

# --- DISPARO (Nuevo) ---
# Esta función detecta cuando tocas la pantalla o haces clic
func _input(event):
	if event is InputEventMouseButton and event.pressed:
		disparar()

func disparar():
	# 1. Crear una copia de la bala
	var nueva_bala = escena_bala.instantiate()
	
	# 2. Ponerla en la posición de la "Boquilla"
	nueva_bala.global_position = $Boquilla.global_position
	
	# 3. Añadirla al mundo (no a la nave, para que se mueva libre)
	get_parent().add_child(nueva_bala)


func crear_asteroide() -> void:
	pass # Replace with function body.
