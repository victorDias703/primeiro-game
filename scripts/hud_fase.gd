class_name HudFase
extends CanvasLayer

var idFase: int = 0
var _tween_mensagem: Tween

@onready var _label_chaves: Label = %LabelChaves
@onready var _titulo: Label = %Titulo
@onready var _subtitulo: Label = %Subtitulo
@onready var _mensagem: Label = %Mensagem
@onready var _barra_chefe: ProgressBar = %BarraChefe
@onready var _nome_chefe: Label = %NomeChefe
@onready var _pausa: Control = %Pausa
@onready var _final: Control = %Final
@onready var _game_over: Control = %GameOver

func _ready() -> void:
	_pausa.visible = false
	_final.visible = false
	_game_over.visible = false
	_mensagem.modulate.a = 0.0
	mostrar_barra_chefe(false)

func mostrar_titulo(numero: int, nome: String, descricao: String) -> void:
	_titulo.text = "Fase %d - %s" % [numero, nome]
	_subtitulo.text = descricao
	var tween := create_tween()
	tween.tween_interval(3.0)
	tween.tween_property(_titulo, "modulate:a", 0.0, 0.8)
	tween.parallel().tween_property(_subtitulo, "modulate:a", 0.0, 0.8)

# Some com o nome da fase na hora (ex.: quando uma dica do tutorial aparece)
func esconder_titulo() -> void:
	_titulo.modulate.a = 0.0
	_subtitulo.modulate.a = 0.0

func atualizar_chaves(coletadas: int, total: int) -> void:
	_label_chaves.text = "%d/%d" % [coletadas, total]
	if coletadas >= total:
		_label_chaves.add_theme_color_override("font_color", Color(0.5, 1.0, 0.5))

func mensagem(texto: String, cor: Color = Color(1.0, 1.0, 0.85)) -> void:
	_mensagem.text = texto
	_mensagem.add_theme_color_override("font_color", cor)
	if _tween_mensagem and _tween_mensagem.is_valid():
		_tween_mensagem.kill()
	_mensagem.modulate.a = 1.0
	_tween_mensagem = create_tween()
	_tween_mensagem.tween_interval(1.6)
	_tween_mensagem.tween_property(_mensagem, "modulate:a", 0.0, 0.5)

func barra_chefe_visivel() -> bool:
	return _barra_chefe.visible

func mostrar_barra_chefe(visivel: bool) -> void:
	_barra_chefe.visible = visivel
	_nome_chefe.visible = visivel

func atualizar_barra_chefe(atual: int, maximo: int) -> void:
	_barra_chefe.max_value = maximo
	_barra_chefe.value = atual
	if atual <= 0:
		mostrar_barra_chefe(false)

func _unhandled_input(event: InputEvent) -> void:
	if _final.visible or _game_over.visible:
		return
	if event.is_action_pressed("ui_cancel"):
		if _pausa.visible:
			_on_continuar_pressed()
		else:
			_pausa.visible = true
			Sons.tocar("pausa")
			get_tree().paused = true
			%Continuar.grab_focus()
		get_viewport().set_input_as_handled()

func _on_continuar_pressed() -> void:
	_pausa.visible = false
	get_tree().paused = false

func _on_reiniciar_pressed() -> void:
	get_tree().paused = false
	controladorFases.call_deferred("iniciarFase", idFase)

func _on_seletor_pressed() -> void:
	get_tree().paused = false
	controladorFases.call_deferred("carregarFase", 0)

func _on_proxima_pressed() -> void:
	get_tree().paused = false
	controladorFases.call_deferred("iniciarFase", idFase + 1)

func mostrar_game_over() -> void:
	Sons.tocar("game_over")
	_pausa.visible = false
	_mensagem.modulate.a = 0.0
	esconder_titulo()
	if controladorFases.checkpointAtivo:
		%InfoGameOver.text = "Você perdeu todas as vidas\nTentar de novo volta no checkpoint"
	_game_over.visible = true
	_game_over.modulate.a = 0.0
	create_tween().tween_property(_game_over, "modulate:a", 1.0, 0.4)
	# Congela inimigos e plataformas enquanto a tela está aberta
	get_tree().paused = true
	%TentarNovamente.grab_focus()

func _on_tentar_novamente_pressed() -> void:
	get_tree().paused = false
	# Recarrega a fase mantendo o checkpoint e as chaves já pegas
	controladorFases.call_deferred("carregarFase", idFase)

func _on_menu_principal_pressed() -> void:
	get_tree().paused = false
	controladorFases.faseCarregada = null
	controladorFases.idFaseAtual = -1
	get_tree().change_scene_to_file("res://principal.tscn")

func mostrar_fase_concluida(diamantes: int, total_diamantes: int, ultima_fase: bool) -> void:
	Sons.tocar("fase_concluida")
	_pausa.visible = false
	esconder_titulo()
	%TituloFinal.text = "Você salvou Sunny Land!" if ultima_fase else "Fase %d concluída!" % idFase
	%InfoFinal.text = "Diamantes: %d/%d" % [diamantes, total_diamantes]
	if ultima_fase:
		%InfoFinal.text += "\nObrigado por jogar!"
	%Proxima.visible = not ultima_fase
	_mensagem.modulate.a = 0.0
	_final.visible = true
	_final.modulate.a = 0.0
	create_tween().tween_property(_final, "modulate:a", 1.0, 0.4)
	get_tree().paused = true
	if ultima_fase:
		%SeletorFinal.call_deferred("grab_focus")
	else:
		%Proxima.call_deferred("grab_focus")
