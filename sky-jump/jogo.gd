extends Node2D

const META_MOEDAS = 2
@onready var tela_vitoria = $CanvasLayer/vitoria
@onready var placar_label = $CanvasLayer/PlacarLabel
@onready var player = $player
@onready var camera = $Camera2D
@onready var parallax = $ParallaxBackground
@onready var plataforma_inicial = $Plataformas/PlataformaInicial
@onready var gerador = $gerador_de_plataformas
@onready var morte = $Morte

var total_moedas = 0
var inicio_ativado = false
var jogo_terminado = false
var pontuaciom_maxima = 0

const VELOCIDADE_CAMERA = 120.0
const DISTANCIA_PLAYER_CAMERA = 60.0

func _ready():
	var tela_fim = get_node_or_null("CanvasLayer/fim do jogo")
	if tela_fim != null:
		tela_fim.hide()
	if tela_vitoria:
		tela_vitoria.hide()
	parallax.visible = true

	camera.global_position = Vector2(
		player.global_position.x,
		player.global_position.y - DISTANCIA_PLAYER_CAMERA
	)

	camera.make_current()

	morte.body_entered.connect(_on_morte_body_entered)
func adicionar_moeda():
		total_moedas += 1
		if placar_label:
			placar_label.text = "Moedas: " + str(total_moedas)+ " / " + str(META_MOEDAS)
		if total_moedas >= META_MOEDAS and not jogo_terminado:
			ganhar_jogo()
func ganhar_jogo(): # ou ganhe_jogo
	jogo_terminado = true
	player.set_physics_process(false) # Congela o player
	if gerador:
		gerador.set_process(false) # Para o gerador de plataformas
	if tela_vitoria:
		tela_vitoria.show() # Mostra a tela de parabéns!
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
		# Ativa o gerador
		gerador.ativar()

func _on_morte_body_entered(body):
	if body == player and not jogo_terminado:
		jogo_terminado = true

		player.velocity = Vector2.ZERO
		player.set_physics_process(false)

		gerador.set_process(false)
		print("FIM DE JOGO!")
		var tela_fim = get_node_or_null("CanvasLayer/fim do jogo")
		if tela_fim != null:
			tela_fim.show()
