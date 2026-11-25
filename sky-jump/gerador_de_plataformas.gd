extends Node2D

@export var plataforma_scene: PackedScene
@export var moeda_scene: PackedScene
@onready var player = get_parent().get_node("player")
@onready var plataformas = get_parent().get_node("Plataformas")
@onready var camera = get_parent().get_node("Camera2D")

var ativo = false
var proxima_altura = 0.0
var indice_plataforma = 0

const QUANTIDADE_INICIAL = 3

const DISTANCIA_MINIMA = 100.0
const DISTANCIA_MAXIMA = 115.0
const DISTANCIA_GERACAO = 800.0

const DISTANCIA_X_MIN = 125.0
const DISTANCIA_X_MAX = 150.0

const MEIA_LARGURA = 68.0
const MARGEM = 12.0

func _ready():
	gerar_plataformas_iniciais()
	proxima_altura = player.global_position.y - (
		80.0 + QUANTIDADE_INICIAL * DISTANCIA_MAXIMA
	)

func gerar_plataformas_iniciais():
	for i in range(QUANTIDADE_INICIAL):
		var altura = player.global_position.y - (
			80.0 + i * DISTANCIA_MAXIMA
		)
		criar_plataforma(altura)

func ativar():
	ativo = true

	gerar_ate_limite()

func _process(_delta):
	if ativo:
		gerar_ate_limite()
# Gera plataformas acima do jogador
func gerar_ate_limite():
	while proxima_altura > player.global_position.y - DISTANCIA_GERACAO:
		criar_plataforma(proxima_altura)
		proxima_altura -= randf_range(
			DISTANCIA_MINIMA,
			DISTANCIA_MAXIMA
		)


func criar_plataforma(altura: float):
	var plataforma = plataforma_scene.instantiate()

	plataformas.add_child(plataforma)

	var lado = -1 if indice_plataforma % 2 == 0 else 1

	var largura_tela = get_viewport_rect().size.x / camera.zoom.x

	var limite_esquerdo = camera.global_position.x - largura_tela / 2.0 + MEIA_LARGURA + MARGEM
	var limite_direito = camera.global_position.x + largura_tela / 2.0 - MEIA_LARGURA - MARGEM
	
	var distancia = randf_range(DISTANCIA_X_MIN, DISTANCIA_X_MAX)
	
	var posicao_x = player.global_position.x + lado * distancia
	
	posicao_x = clamp(
		posicao_x,
		limite_esquerdo,
		limite_direito
	)
	
	plataforma.global_position = Vector2(posicao_x, altura)

	if moeda_scene and randf() > 0.4:
		var moeda = moeda_scene.instantiate()
		plataformas.add_child(moeda)
		moeda.global_position = Vector2(posicao_x, altura - 40.0)

	indice_plataforma += 1
