extends Node

const PASTA := "res://assets/sons/%s.wav"
const BARRAMENTO := "Efeitos"
const TOTAL_CANAIS := 12          # quantos sons podem tocar ao mesmo tempo
const DISTANCIA_AUDIVEL := 260.0  # em pixels, a partir do centro da câmera

# Volume (dB) de cada som, para equilibrar uns com os outros
const VOLUMES := {
	"pulo": -8.0,
	"clique": -6.0,
	"mergulho": -6.0,
	"plataforma_treme": -4.0,
}

var _cache: Dictionary = {}
var _canais: Array[AudioStreamPlayer] = []
var _proximo: int = 0

func _ready() -> void:
	# Continua funcionando com o jogo pausado (menus de pausa e game over)
	process_mode = Node.PROCESS_MODE_ALWAYS
	_criar_barramento()
	for i in TOTAL_CANAIS:
		var canal := AudioStreamPlayer.new()
		canal.bus = BARRAMENTO
		add_child(canal)
		_canais.append(canal)
	# Liga o som de clique em todo botão que entrar na árvore de cenas
	get_tree().node_added.connect(_on_node_added)

# Toca um efeito pelo nome do arquivo (sem extensão).
# variacao_tom muda o tom aleatoriamente (ex.: 0.1 = ±10%) para não ficar repetitivo.
func tocar(nome: String, variacao_tom: float = 0.0) -> void:
	var som := _carregar(nome)
	if som == null:
		return
	var canal := _canal_livre()
	canal.stream = som
	canal.volume_db = VOLUMES.get(nome, 0.0)
	canal.pitch_scale = 1.0 + randf_range(-variacao_tom, variacao_tom)
	canal.play()

# Igual a tocar(), mas ignora sons de inimigos que estão longe da tela
func tocar_em(nome: String, posicao: Vector2, variacao_tom: float = 0.0) -> void:
	var camera := get_viewport().get_camera_2d()
	if camera and camera.get_screen_center_position().distance_to(posicao) > DISTANCIA_AUDIVEL:
		return
	tocar(nome, variacao_tom)

# Volume geral dos efeitos (0.0 a 1.0)
func definir_volume(valor: float) -> void:
	var indice := AudioServer.get_bus_index(BARRAMENTO)
	AudioServer.set_bus_volume_db(indice, linear_to_db(clampf(valor, 0.0001, 1.0)))

func _carregar(nome: String) -> AudioStream:
	if not _cache.has(nome):
		var caminho := PASTA % nome
		if not ResourceLoader.exists(caminho):
			push_warning("Som não encontrado: " + caminho)
			_cache[nome] = null
		else:
			_cache[nome] = load(caminho)
	return _cache[nome]

# Usa um canal parado; se todos estiverem ocupados, reaproveita o mais antigo
func _canal_livre() -> AudioStreamPlayer:
	for canal in _canais:
		if not canal.playing:
			return canal
	var canal := _canais[_proximo]
	_proximo = (_proximo + 1) % _canais.size()
	return canal

# Barramento separado da música, para ajustar o volume dos efeitos à parte
func _criar_barramento() -> void:
	if AudioServer.get_bus_index(BARRAMENTO) != -1:
		return
	AudioServer.add_bus()
	var indice := AudioServer.bus_count - 1
	AudioServer.set_bus_name(indice, BARRAMENTO)
	AudioServer.set_bus_send(indice, "Master")

func _on_node_added(no: Node) -> void:
	# A marca evita ligar duas vezes se o botão sair e voltar para a árvore
	if no is BaseButton and not no.has_meta("som_clique"):
		no.set_meta("som_clique", true)
		no.pressed.connect(tocar.bind("clique"))
