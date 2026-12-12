class_name Espinho
extends Area2D

# Espinhos (cena: prefabs/espinho.tscn): machucam o jogador enquanto ele
# estiver encostado e o jogam para cima.

func _physics_process(_delta: float) -> void:
	for corpo in get_overlapping_bodies():
		if corpo is Player and not corpo.invulneravel and corpo.controlavel:
			corpo.perder_vida(1)
			corpo.velocity.y = -260.0
			corpo.pulando = false
