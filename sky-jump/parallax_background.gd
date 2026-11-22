extends ParallaxBackground

@export var velocidade_vertical = 35.0

func _process(delta):
	# Move o fundo continuamente para cima/baixo de forma suave
	scroll_offset.y += velocidade_vertical * delta
