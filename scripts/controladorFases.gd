extends Node

# Autoload que controla qual fase está carregada, o progresso (fases liberadas /
# completadas) e o estado da tentativa atual (chaves coletadas e checkpoint).

const ARQUIVO_PROGRESSO := "user://progresso.cfg"
const TOTAL_FASES := 5

var principal  : Node2D = null
var faseCarregada : fase = null
var idFaseAtual  : int = -1

var fasesDisponiveis : Array[dadosFase]

# Estado da tentativa atual (é mantido quando o jogador morre e a fase recarrega)
var chavesColetadas : Array[int] = []
var checkpointAtivo : bool = false
var posicaoCheckpoint : Vector2 = Vector2.ZERO

func _ready() -> void:
	# Continua ouvindo o F11 mesmo com o jogo pausado
	process_mode = Node.PROCESS_MODE_ALWAYS
	# Abre em tela cheia na resolução do monitor (o jogo é desenhado em 320x180
	# e o Godot estica a imagem para caber na tela)
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)

# F11 alterna entre tela cheia e janela
func _unhandled_input(event : InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_F11:
		if DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		else:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		get_viewport().set_input_as_handled()

func fecharfase() -> void :
	if is_instance_valid(faseCarregada):
		# Remove da árvore na hora para a fase antiga não interferir na nova
		# (câmera, contagem de diamantes, sinais...)
		if faseCarregada.get_parent():
			faseCarregada.get_parent().remove_child(faseCarregada)
		faseCarregada.queue_free()

	faseCarregada = null

# Começa uma fase do zero (vindo do seletor ou do botão "reiniciar")
func iniciarFase(idFase : int) -> void:
	limparTentativa()
	carregarFase(idFase)

func carregarFase(idFase : int) -> void:
	print("Carregando: %s" % idFase)
	get_tree().paused = false
	_garantir_fases()

	if idFase != idFaseAtual:
		limparTentativa()

	fecharfase()

	var dadofase = carregarDados(idFase)

	if not dadofase:
		print("erro fase não esta no Array")
		return

	idFaseAtual = idFase
	var caminhoFase = "res://fases/%s/fase.tscn" % idFase
	if not is_instance_valid(principal):
		get_tree().change_scene_to_file(caminhoFase)
		return

	var faseCaminho := load(caminhoFase)

	if faseCaminho:
		faseCarregada = faseCaminho.instantiate() as fase

		if is_instance_valid(faseCarregada):
			principal.add_child(faseCarregada)
		else:
			print("erro ao instanciar a fase")
	else:
		print("Fase não existe")

func _garantir_fases() -> void:
	if not fasesDisponiveis.is_empty():
		return
	var nomes := [
		"Seletor",
		"Floresta Ensolarada (Tutorial)",
		"Pântano ao Entardecer",
		"Caverna Sombria",
		"Ruínas Celestes",
		"Fortaleza Vulcânica",
	]
	for i in nomes.size():
		var dados := dadosFase.new()
		dados.idFase = i
		dados.nomeFase = nomes[i]
		dados.faseDesbloqueada = i <= 1
		dados.faseCompletada = false
		fasesDisponiveis.append(dados)
	carregarProgresso()

func carregarDados(id : int) -> dadosFase:
	_garantir_fases()
	var faseRetornando : dadosFase = null

	for nivel : dadosFase in fasesDisponiveis:
		if nivel.idFase == id:
			faseRetornando = nivel

	return faseRetornando

func estaDesbloqueada(id : int) -> bool:
	for nivel in fasesDisponiveis:
		if nivel.idFase == id:
			return nivel.faseDesbloqueada
	return false

func desbloquearFase(id : int) -> void:
	for nivel in fasesDisponiveis:
		if nivel.idFase == id && !estaDesbloqueada(id):
			nivel.faseDesbloqueada = true

func estaCompletada(id : int) -> bool:
	for nivel in fasesDisponiveis:
		if nivel.idFase == id:
			return nivel.faseCompletada
	return false

func faseCompletada(id : int) -> void:
	for nivel in fasesDisponiveis:
		if nivel.idFase == id && !estaCompletada(id):
			nivel.faseCompletada = true

# Marca a fase como completa, libera a próxima e salva no disco
func concluirFase(id : int) -> void:
	_garantir_fases()
	faseCompletada(id)
	desbloquearFase(id + 1)
	limparTentativa()
	salvarProgresso()

func limparTentativa() -> void:
	chavesColetadas.clear()
	checkpointAtivo = false
	posicaoCheckpoint = Vector2.ZERO

func registrarChave(idChave : int) -> void:
	if not chavesColetadas.has(idChave):
		chavesColetadas.append(idChave)

func chaveJaColetada(idChave : int) -> bool:
	return chavesColetadas.has(idChave)

func salvarCheckpoint(posicao : Vector2) -> void:
	checkpointAtivo = true
	posicaoCheckpoint = posicao

var _musica : AudioStreamPlayer

func tocarMusica(tom : float) -> void:
	if not is_instance_valid(_musica):
		_musica = AudioStreamPlayer.new()
		var faixa := (load("res://assets/musica/walkyandtalky.ogg") as AudioStream).duplicate()
		if "loop" in faixa:
			faixa.loop = true
		_musica.stream = faixa
		_musica.volume_db = -10.0
		_musica.process_mode = Node.PROCESS_MODE_ALWAYS
		add_child(_musica)
	# Cada cenário toca a música num tom diferente (mais grave na caverna, mais agudo no fim)
	_musica.pitch_scale = tom
	if not _musica.playing:
		_musica.play()

func salvarProgresso() -> void:
	var arquivo := ConfigFile.new()
	for nivel in fasesDisponiveis:
		arquivo.set_value("fases", "desbloqueada_%d" % nivel.idFase, nivel.faseDesbloqueada)
		arquivo.set_value("fases", "completada_%d" % nivel.idFase, nivel.faseCompletada)
	arquivo.save(ARQUIVO_PROGRESSO)

func carregarProgresso() -> void:
	var arquivo := ConfigFile.new()
	if arquivo.load(ARQUIVO_PROGRESSO) != OK:
		return
	for nivel in fasesDisponiveis:
		nivel.faseDesbloqueada = nivel.faseDesbloqueada or arquivo.get_value("fases", "desbloqueada_%d" % nivel.idFase, false)
		nivel.faseCompletada = arquivo.get_value("fases", "completada_%d" % nivel.idFase, false)

func apagarProgresso() -> void:
	for nivel in fasesDisponiveis:
		nivel.faseCompletada = false
		nivel.faseDesbloqueada = nivel.idFase <= 1
	salvarProgresso()
