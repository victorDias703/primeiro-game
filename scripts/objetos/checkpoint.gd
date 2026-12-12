class_name Checkpoint
extends Area2D

# Bandeira de checkpoint (cena: prefabs/checkpoint.tscn).
# Se o jogador morrer depois de tocá-la, renasce aqui.

signal ativado

var ativo: bool = false

@onready var _sprite: Sprite2D = $Sprite2D

func marcar_ativo() -> void:
	ativo = true
	_sprite.frame = 1

func _on_body_entered(body: Node2D) -> void:
	if ativo or not body.is_in_group("player"):
		return
	marcar_ativo()
	Sons.tocar("checkpoint")
	controladorFases.salvarCheckpoint(global_position)
	ativado.emit()
