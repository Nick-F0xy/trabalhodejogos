extends Area2D

func _ready():
	# Conecta o sinal de quando algum corpo entra na área da moeda
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	# Verifica se quem encostou foi o jogador
	if body.name == "player":

		var jogo = get_tree().current_scene
		if jogo.has_method("adicionar_moeda"):
			jogo.adicionar_moeda()

		print("Moeda coletada!")

		queue_free()
