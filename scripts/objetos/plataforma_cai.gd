class_name PlataformaCai
extends AnimatableBody2D

# Plataforma que treme e cai pouco depois de o jogador pisar nela
# (cena: prefabs/plataforma_cai.tscn). Volta depois de um tempo.

@export var tempo_aviso: float = 0.5
@export var tempo_volta: float = 3.0

var _origem: Vector2
var _ativada: bool = false

@onready var _sprite: Sprite2D = $Sprite2D
@onready var _forma: CollisionShape2D = $CollisionShape2D

func _ready() -> void:
	_origem = position

func _on_sensor_body_entered(body: Node2D) -> void:
	if _ativada or not body.is_in_group("player"):
		return
	_ativada = true
	Sons.tocar("plataforma_treme", 0.1)

	# Treme avisando que vai cair
	var tremor := create_tween()
	for i in 5:
		tremor.tween_property(_sprite, "position:x", 1.5, tempo_aviso / 10.0)
		tremor.tween_property(_sprite, "position:x", -1.5, tempo_aviso / 10.0)
	await tremor.finished
	_sprite.position.x = 0

	# Cai e some
	var queda := create_tween()
	queda.tween_property(self, "position:y", _origem.y + 160.0, 0.8).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_QUAD)
	queda.parallel().tween_property(_sprite, "modulate:a", 0.0, 0.8)
	await get_tree().create_timer(0.15).timeout
	_forma.set_deferred("disabled", true)
	await queda.finished

	# Reaparece no lugar original
	await get_tree().create_timer(tempo_volta).timeout
	position = _origem
	_forma.set_deferred("disabled", false)
	var volta := create_tween()
	volta.tween_property(_sprite, "modulate:a", 1.0, 0.3)
	_ativada = false
