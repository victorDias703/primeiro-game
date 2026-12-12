class_name FaseJogavel
extends fase

const CENA_CHAVE := preload("res://prefabs/chave.tscn")
const ID_CHAVE_CHEFE := 100

@export var nomeFase: String = ""
@export var tom_musica: float = 1.0 # tom da música (cada cenário tem o seu)

var porta: PortaTrancada
var chefe: CharacterBody2D
var total_chaves: int = 0
var chaves_coletadas: int = 0

@onready var jogador: Player = %Player
@onready var camera: Camera2D = %Camera
@onready var hud: HudFase = %Hud
@onready var ui_pontos: Node = %PontosUi
@onready var itens: Node2D = %Itens

func _ready() -> void:
	super._ready()
	jogador.remote_transform_2d.remote_path = jogador.remote_transform_2d.get_path_to(camera)
	jogador.morreu.connect(hud.mostrar_game_over)

	for chave in _da_fase("chaves"):
		total_chaves += 1
		if controladorFases.chaveJaColetada(chave.idChave):
			chaves_coletadas += 1
			chave.queue_free()
		else:
			chave.chave_coletada.connect(_on_chave_coletada)

	var chefes := _da_fase("chefe")
	if not chefes.is_empty():
		chefe = chefes[0]
		total_chaves += 1
		if controladorFases.chaveJaColetada(ID_CHAVE_CHEFE):
			chaves_coletadas += 1
			chefe.queue_free()
			chefe = null
		else:
			chefe.vida_mudou.connect(hud.atualizar_barra_chefe)
			chefe.derrotado.connect(_on_chefe_derrotado)

	var portas := _da_fase("porta")
	if not portas.is_empty():
		porta = portas[0]
		porta.tentou_abrir_trancada.connect(_on_porta_trancada)
		porta.jogador_entrou.connect(_concluir_fase)
		if chaves_coletadas >= total_chaves:
			porta.destrancar()

	for bandeira in _da_fase("checkpoints"):
		bandeira.ativado.connect(hud.mensagem.bind("Checkpoint!", Color(0.5, 1.0, 0.5)))
		# Checkpoint pego numa tentativa anterior (o jogador morreu e a fase recarregou)
		if controladorFases.checkpointAtivo and bandeira.global_position.distance_to(controladorFases.posicaoCheckpoint) < 1.0:
			bandeira.marcar_ativo()
			jogador.global_position = bandeira.global_position - Vector2(0, 16)

	camera.global_position = jogador.global_position
	camera.reset_smoothing()

	hud.idFase = idFase
	hud.atualizar_chaves(chaves_coletadas, total_chaves)
	var plural := "chave" if total_chaves == 1 else "chaves"
	hud.mostrar_titulo(idFase, nomeFase, "Encontre %d %s para abrir a porta" % [total_chaves, plural])
	if chefe:
		hud.atualizar_barra_chefe(chefe.max_health, chefe.max_health)

	controladorFases.tocarMusica(tom_musica)

# Nós de um grupo que pertencem a esta fase
func _da_fase(grupo: String) -> Array:
	return get_tree().get_nodes_in_group(grupo).filter(func(no): return is_ancestor_of(no))

func _process(_delta: float) -> void:
	# Mostra a barra do chefe quando o jogador chega perto da arena
	if is_instance_valid(chefe) and chefe.health > 0 and not hud.barra_chefe_visivel():
		if jogador.global_position.distance_to(chefe.global_position) < 220.0:
			hud.mostrar_barra_chefe(true)
			hud.mensagem("Derrote o Gambá Gigante!", Color(1.0, 0.5, 0.4))

func _on_chave_coletada(chave: Chave) -> void:
	controladorFases.registrarChave(chave.idChave)
	chaves_coletadas += 1
	hud.atualizar_chaves(chaves_coletadas, total_chaves)
	if chaves_coletadas >= total_chaves:
		if porta:
			porta.destrancar()
			Sons.tocar("porta_abre")
		hud.mensagem("Todas as chaves! A porta está aberta!", Color(0.5, 1.0, 0.5))
	else:
		hud.mensagem("Chave %d/%d" % [chaves_coletadas, total_chaves], Color(1.0, 0.85, 0.3))

func _on_porta_trancada() -> void:
	var faltam := total_chaves - chaves_coletadas
	hud.mensagem("Trancada! Falta%s %d %s" % ["" if faltam == 1 else "m", faltam, "chave" if faltam == 1 else "chaves"], Color(1.0, 0.5, 0.4))

func _on_chefe_derrotado(posicao: Vector2) -> void:
	hud.mostrar_barra_chefe(false)
	hud.mensagem("O chefe deixou cair uma chave!", Color(1.0, 0.85, 0.3))
	call_deferred("_soltar_chave_do_chefe", posicao - Vector2(0, 24))

func _soltar_chave_do_chefe(posicao: Vector2) -> void:
	var chave: Chave = CENA_CHAVE.instantiate()
	chave.idChave = ID_CHAVE_CHEFE
	chave.position = posicao
	chave.chave_coletada.connect(_on_chave_coletada)
	itens.add_child(chave)

func _concluir_fase() -> void:
	jogador.controlavel = false
	jogador.velocity = Vector2.ZERO
	jogador.anim.play("idle")
	var tween := create_tween()
	tween.tween_property(jogador, "modulate:a", 0.0, 0.4)
	await tween.finished
	controladorFases.concluirFase(idFase)
	hud.mostrar_fase_concluida(ui_pontos.diamantes_coletados, ui_pontos.total_diamantes, idFase >= controladorFases.TOTAL_FASES)
