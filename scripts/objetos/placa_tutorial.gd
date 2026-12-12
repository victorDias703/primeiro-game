@tool
class_name PlacaTutorial
extends Area2D

# Placa do tutorial (cena: prefabs/placa_tutorial.tscn).
# Mostra uma dica quando o jogador chega perto. O texto é editado no Inspetor
# (campo "texto") e já aparece no editor.

@export_multiline var texto: String = "":
	set(valor):
		texto = valor
		if is_node_ready():
			_texto.text = valor

var _tween: Tween

@onready var _texto: Label = $Texto

func _ready() -> void:
	_texto.text = texto
	# No jogo a dica começa escondida; no editor fica visível para facilitar
	if not Engine.is_editor_hint():
		_texto.modulate.a = 0.0

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		# Tira o nome da fase da tela para não ficar por cima da dica
		get_tree().call_group("hud", "esconder_titulo")
		_mostrar(1.0)

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		_mostrar(0.0)

func _mostrar(alpha: float) -> void:
	if _tween and _tween.is_valid():
		_tween.kill()
	_tween = create_tween()
	_tween.tween_property(_texto, "modulate:a", alpha, 0.25)
