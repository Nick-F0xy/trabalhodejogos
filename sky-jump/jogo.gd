extends Node2D

@onready var player = $player
@onready var camera = $Camera2D
@onready var parallax = $ParallaxBackground
@onready var plataforma_inicial = $Plataformas/PlataformaInicial
@onready var gerador = $gerador_de_plataformas
@onready var morte = $Morte

var inicio_ativado = false
var jogo_terminado = false

const VELOCIDADE_CAMERA = 120.0
const DISTANCIA_PLAYER_CAMERA = 60.0

func _ready():
	# Esconde o cenário inicialmente
	parallax.visible = true

	camera.global_position = Vector2(
		player.global_position.x,
		player.global_position.y - DISTANCIA_PLAYER_CAMERA
	)

	camera.make_current()

	morte.body_entered.connect(_on_morte_body_entered)

func _process(delta: float):

	if jogo_terminado:
		return

	if inicio_ativado:

		var alvo_y = player.global_position.y - DISTANCIA_PLAYER_CAMERA

		if alvo_y < camera.global_position.y:
			camera.global_position.y = move_toward(
			camera.global_position.y,
			alvo_y,
			VELOCIDADE_CAMERA * delta
		)

	# Detecta o primeiro pulo
	if player.ja_pulou and not inicio_ativado:
		inicio_ativado = true

		# Remove a plataforma inicial
		plataforma_inicial.queue_free()

		# Ativa o gerador
		gerador.ativar()
func _on_morte_body_entered(body):
	if body == player and not jogo_terminado:
		jogo_terminado = true

		player.velocity = Vector2.ZERO
		player.set_physics_process(false)

		gerador.set_process(false)
		print("FIM DE JOGO!")
		var tela_fim = get_node_or_null("fim do jogo")
		if tela_fim != null:
			tela_fim.show()
