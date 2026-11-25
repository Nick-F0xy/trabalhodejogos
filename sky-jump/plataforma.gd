extends StaticBody2D

@onready var timer = $Timer
var jogador_tocou = false

func _ready():
	# Desligamos o autostart para ele não começar sozinho
	timer.stop()
	# Conectamos o sinal do timer
	if not timer.timeout.is_connected(_on_timer_timeout):
		timer.timeout.connect(_on_timer_timeout)

# Esta função pode ser chamada quando o jogador aterrissa na plataforma
func iniciar_desaparecimento():
	if jogador_tocou:
		return # Evita reiniciar se já tiver começado
	
	jogador_tocou = true
	
	# Calcula a dificuldade com base nas moedas atuais
	var jogo = get_tree().current_scene
	var moedas_atuais = 0
	if jogo and "total_moedas" in jogo:
		moedas_atuais = jogo.total_moedas
	
	var tempo_base = 2.0
	var tempo_reduzido = max(0.8, tempo_base - (moedas_atuais * 0.1))
	
	timer.wait_time = tempo_reduzido
	timer.start()

func _on_timer_timeout():
	queue_free()
