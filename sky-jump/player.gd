
extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -520.0

@onready var sprite = $AnimatedSprite2D

var pulando = false
var ja_pulou = false
func _physics_process(delta: float) -> void: 

	if not is_on_floor():
		velocity += get_gravity() * delta

	# Pulo
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		ja_pulou = true
	elif Input.is_action_just_pressed("ui_up") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		ja_pulou = true
	# Movimento horizontal
	var direction := Input.get_axis("ui_left", "ui_right")

	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

	for i in range(get_slide_collision_count()):
		var collision = get_slide_collision(i)
		var collider = collision.get_collider()
		
		# Se o objeto tocado tiver a função de sumir, ela inicia o cronômetro
		if collider and collider.has_method("iniciar_desaparecimento"):
			collider.iniciar_desaparecimento()

	if not is_on_floor():
		pulando = true
	else:
		pulando = false

	# Controle dos SpriteFrames
	if pulando:
		sprite.frame = 3

	elif Input.is_action_pressed("ui_left"):
		sprite.frame = 2

	elif Input.is_action_pressed("ui_right"):
		sprite.frame = 1

	else:
		sprite.frame = 0
