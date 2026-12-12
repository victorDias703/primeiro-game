class_name Chave
extends Area2D

# Chave coletável (cena: prefabs/chave.tscn).
# A fase precisa de todas as chaves para destrancar a porta de saída.
# idChave deve ser diferente em cada chave da mesma fase.

signal chave_coletada(chave: Chave)

const FEEDBACK := preload("res://prefabs/feedback/feedback.tscn")

@export var idChave: int = 0

var coletada: bool = false
var _tempo: float = 0.0

@onready var _sprite: Sprite2D = $Sprite2D

func _process(delta: float) -> void:
	# Flutua e "gira" (achata no eixo X) para parecer uma chave mágica
	_tempo += delta
	_sprite.position.y = sin(_tempo * 3.0) * 2.0
	_sprite.scale.x = cos(_tempo * 2.5)

func _on_body_entered(body: Node2D) -> void:
	if coletada or not body.is_in_group("player"):
		return
	coletada = true
	Sons.tocar("chave")
	var feedback := FEEDBACK.instantiate()
	get_parent().add_child(feedback)
	feedback.global_position = global_position
	chave_coletada.emit(self)
	queue_free()
