extends ParallaxBackground

# La velocidad a la que bajan las estrellas
var velocidad_scroll = 500

func _process(delta):
	# Movemos el "offset" (desplazamiento) del fondo constantemente
	scroll_offset.y += velocidad_scroll * delta
