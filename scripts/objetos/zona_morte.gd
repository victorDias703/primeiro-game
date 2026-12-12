class_name ZonaMorte
extends Area2D

# Área que mata o jogador na hora (água do pântano, lava, queda no abismo).
# O tamanho é o CollisionShape2D filho, ajustado na cena da fase.

func _on_body_entered(body: Node2D) -> void:
	if body is Player and body.current_state != Player.State.DIE:
		body.invulneravel = false
		body.perder_vida(body.vida_atual)
