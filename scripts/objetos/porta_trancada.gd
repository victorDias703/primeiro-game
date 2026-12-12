class_name PortaTrancada
extends Area2D

# Porta de saída da fase (cena: prefabs/porta_trancada.tscn).
# Fica trancada até o jogador pegar todas as chaves.
# Com a porta aberta, o jogador aperta CIMA (W / seta) para entrar.

signal jogador_entrou
signal tentou_abrir_trancada

const TEX_ABERTA := preload("res://assets/environment/props/door-opened.png")

var trancada: bool = true
var jogador_na_porta: bool = false
var usada: bool = false
var _tempo: float = 0.0

@onready var _sprite: Sprite2D = $Sprite2D
@onready var _cadeado: Sprite2D = $Cadeado
@onready var _aviso: Label = $Aviso

func _ready() -> void:
	_aviso.visible = false

func destrancar() -> void:
	if not trancada:
		return
	trancada = false
	_sprite.texture = TEX_ABERTA
	var tween := create_tween()
	tween.tween_property(_cadeado, "position:y", -40.0, 0.4)
	tween.parallel().tween_property(_cadeado, "modulate:a", 0.0, 0.4)
	_aviso.text = "▲ Entrar"
	_aviso.visible = jogador_na_porta

func _process(delta: float) -> void:
	_tempo += delta
	if _aviso.visible:
		_aviso.position.y = -48 + sin(_tempo * 6.0) * 1.5
	if trancada:
		_cadeado.position.y = -16 + sin(_tempo * 4.0) * 1.0

	if jogador_na_porta and not usada and _apertou_cima():
		if trancada:
			Sons.tocar("porta_trancada")
			tentou_abrir_trancada.emit()
		else:
			usada = true
			Sons.tocar("entrar_porta")
			_aviso.visible = false
			jogador_entrou.emit()

func _apertou_cima() -> bool:
	for acao in ["up", "ui_up", "cima"]:
		if InputMap.has_action(acao) and Input.is_action_just_pressed(acao):
			return true
	return false

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		jogador_na_porta = true
		_aviso.text = "Trancada" if trancada else "▲ Entrar"
		_aviso.visible = true

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		jogador_na_porta = false
		_aviso.visible = false
