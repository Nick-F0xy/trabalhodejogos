
extends StaticBody2D

@onready var detector = $Detector

var temporizador_ativado = false

func _ready():
	detector.body_entered.connect(_on_body_entered)


func _on_body_entered(body):
	if body.name == "player" and not temporizador_ativado:

		temporizador_ativado = true

		print("Jogador tocou na plataforma! Contagem iniciada.")

		await get_tree().create_timer(1.5).timeout

		print("Plataforma desaparecendo!")

		queue_free()
