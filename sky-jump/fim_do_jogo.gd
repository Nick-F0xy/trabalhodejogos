extends Control

@onready var botao_reiniciar = $BotaoReiniciar 

func _ready():

	hide()
	botao_reiniciar.pressed.connect(_on_botao_reiniciar_pressed)


func _on_botao_reiniciar_pressed():

	get_tree().reload_current_scene()
