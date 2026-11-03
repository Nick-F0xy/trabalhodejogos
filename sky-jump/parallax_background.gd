extends ParallaxBackground
@export var speed := 200.0

func _process(delta):
	scroll_offset.y += speed * delta

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
