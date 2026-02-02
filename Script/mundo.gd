extends Node2D

# --- VARIABLES (Deben estar arriba del todo) ---
var puntos = 0
# Asegúrate de que esta línea esté pegada al margen izquierdo, sin espacios antes
var escena_game_over = preload("res://Scene/Interfaz/game_over.tscn")

func _ready():
	# Reiniciamos la dificultad al cargar el mundo
	GameData.reiniciar_dificultad()
	$Spawner/Timer.wait_time = 1.0 # O el tiempo con el que quieras empezar
	# ... resto de tu código ready ...

func sumar_puntos():
	puntos += 5
	$CanvasLayer/TextoPuntos.text = str(puntos)
	
	if puntos > 0 and puntos % 50 == 0:
		GameData.monedas += 1
		GameData.guardar_datos()
		print("¡Moneda ganada! Ahora tienes: ", GameData.monedas)
		# --- 2. AUMENTAMOS LA DIFICULTAD ---
		print("¡NIVEL UP! Más rápido...")
		
		# Aumentamos la velocidad de caída de los asteroides (sumamos 50)
		GameData.velocidad_asteroide += 50
		
		# Hacemos que el Timer dispare más seguido (reducimos el tiempo de espera)
		# Usamos 'max' para que nunca baje de 0.3 segundos (si no sería imposible)
		$Spawner/Timer.wait_time = max(0.3, $Spawner/Timer.wait_time - 0.1)
		print("Dificultad aumentada. Velocidad: ", GameData.velocidad_asteroide, " | Tiempo: ", $Spawner/Timer.wait_time)
# --- FUNCIÓN LIMPIA ---
func fin_del_juego():
	GameData.puntos_partida = puntos
	# 1. Crear la copia de la pantalla
	var pantalla = escena_game_over.instantiate()
	
	# 2. Añadirla al juego (dentro del CanvasLayer)
	$CanvasLayer.add_child(pantalla)
	
	# 3. Guardar y Pausar
	
	get_tree().paused = true
