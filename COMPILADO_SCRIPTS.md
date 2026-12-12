# Compilado de Scripts — SunnyLand

Gerado em: 2026-11-22  
Total de scripts atuais no projeto: **31** (30 arquivos `.gd` e 1 arquivo `.py`).

---

## Alterações da revisão anterior

### 1. Correção do bug no menu de "Fase Concluída" (`%Final`)
- **Causa identificada:**
  1. Em `scripts/controladorFases.gd`, `fasesDisponiveis` e `principal` só eram preenchidos quando o jogo começava por `principal.tscn`. Ao abrir uma fase diretamente (F6) ou sem `principal` inicializado, `carregarFase()` falhava com `"erro fase não esta no Array"` ao clicar em **Próxima fase**, **Seletor de fases**, **Reiniciar fase** ou **Tentar de novo** (e `salvarProgresso()` gravava `progresso.cfg` vazio).
  2. Em `scripts/hud_fase.gd`, `mostrar_fase_concluida()` não pausava o jogo (`get_tree().paused = true`), não fechava o painel de pausa nem ocultava o título, e `_on_proxima_pressed()` não despausava explicitamente antes de carregar a próxima fase.
  3. Em `prefabs/ui/hud_fase.tscn`, os containers `Coluna` de `Pausa`, `Final` e `GameOver` estavam com `layout_mode = 0` (posição) em vez de `layout_mode = 1` com `anchors_preset = 8` (centralização por âncoras).
- **Correção aplicada:** adicionado `_garantir_fases()` e fallback `get_tree().change_scene_to_file()` em `scripts/controladorFases.gd`; adicionados pausa/despausa, limpeza de overlays e `call_deferred("grab_focus")` em `scripts/hud_fase.gd`; corrigidos `layout_mode = 1` e `anchors_preset = 8` em `prefabs/ui/hud_fase.tscn`.

### 2. Scripts removidos
Os arquivos de teste automatizado abaixo foram removidos da pasta `tools/` após confirmação de que não eram referenciados por nenhuma cena ou script do jogo:
- `tools/teste.gd` (e `tools/teste.tscn`, `tools/teste.gd.uid`)
- `tools/teste_fisica.gd` (e `tools/teste_fisica.tscn`, `tools/teste_fisica.gd.uid`)
- `tools/teste_sons.gd` (e `tools/teste_sons.tscn`, `tools/teste_sons.gd.uid`)
- `tools/teste_telas.gd` (e `tools/teste_telas.tscn`, `tools/teste_telas.gd.uid`)

### 3. Scripts refatorados / ajustados
- `scripts/controladorFases.gd`: correção do carregamento direto de fases (`_garantir_fases()` e fallback via `change_scene_to_file`), correção do warning `SHADOWED_VARIABLE` (iterador `faseCarregada` renomeado para `nivel`) e remoção de banners `# -----`.
- `scripts/hud_fase.gd`: correção do fluxo do menu `%Final` (`mostrar_fase_concluida` e `_on_proxima_pressed`), remoção de banners `# -----` e do comentário extenso de cabeçalho.
- `scripts/fase_jogavel.gd`: remoção do bloco extenso de documentação no topo.
- `scripts/sons.gd`: remoção do bloco extenso de documentação no topo e do banner `# ----- Internos -----`.
- `scripts/itens/item_base.gd`: correção do warning `UNUSED_PARAMETER` (`_body`).
- `scripts/itens/cherry.gd`: simplificação da checagem de colisão para `if body is Player:`.
- `scripts/itens/gem.gd`: simplificação da checagem de colisão para `if body is Player:`.
- `scripts/personagens/eagle.gd`: correção dos warnings `UNUSED_PARAMETER` (`_delta` em `_process_patrol`, `_process_dive` e `_process_returning`).
- `scripts/personagens/player.gd`: remoção de banners `# =====` e notas de merge/chat, simplificação da leitura de inputs usando diretamente as ações de `project.godot` e simplificação de `resetar()`.
- `scripts/ui/pontuacao_ui.gd`: remoção de blocos de fallback redundantes, mantendo a busca direta pelo grupo `diamantes`.
- `scripts/ui/vida.gd`: remoção dos banners `# -----` e simplificação de `_buscar_jogador()` para busca direta pelo grupo `player`.

*(Também foram atualizados `prefabs/ui/hud_fase.tscn` para correção de layout das colunas dos menus e `LEIAME.md` apenas para remover menções aos arquivos de teste excluídos de `tools/`.)*

### 4. Scripts mantidos sem alterações
- `fases/0/seletor.gd`
- `scripts/dadosFase.gd`, `scripts/fase.gd`, `scripts/menu.gd`, `scripts/principal.gd`
- `scripts/combate/hit_box.gd`, `scripts/combate/hurt_box.gd`
- `scripts/personagens/frog.gd`, `scripts/personagens/opossum.gd`
- `scripts/objetos/chave.gd`, `scripts/objetos/checkpoint.gd`, `scripts/objetos/chefe.gd`, `scripts/objetos/escada.gd`, `scripts/objetos/espinho.gd`, `scripts/objetos/moving_plataform.gd`, `scripts/objetos/placa_tutorial.gd`, `scripts/objetos/plataforma_cai.gd`, `scripts/objetos/porta_trancada.gd`, `scripts/objetos/zona_morte.gd`
- `tools/gerar_sons.py`

---

## Índice de scripts incluídos
- `fases/0/seletor.gd`
- `scripts/combate/hit_box.gd`
- `scripts/combate/hurt_box.gd`
- `scripts/controladorFases.gd`
- `scripts/dadosFase.gd`
- `scripts/fase.gd`
- `scripts/fase_jogavel.gd`
- `scripts/hud_fase.gd`
- `scripts/itens/cherry.gd`
- `scripts/itens/gem.gd`
- `scripts/itens/item_base.gd`
- `scripts/menu.gd`
- `scripts/objetos/chave.gd`
- `scripts/objetos/checkpoint.gd`
- `scripts/objetos/chefe.gd`
- `scripts/objetos/escada.gd`
- `scripts/objetos/espinho.gd`
- `scripts/objetos/moving_plataform.gd`
- `scripts/objetos/placa_tutorial.gd`
- `scripts/objetos/plataforma_cai.gd`
- `scripts/objetos/porta_trancada.gd`
- `scripts/objetos/zona_morte.gd`
- `scripts/personagens/eagle.gd`
- `scripts/personagens/frog.gd`
- `scripts/personagens/opossum.gd`
- `scripts/personagens/player.gd`
- `scripts/principal.gd`
- `scripts/sons.gd`
- `scripts/ui/pontuacao_ui.gd`
- `scripts/ui/vida.gd`
- `tools/gerar_sons.py`

---

## Código-fonte dos scripts

### `fases/0/seletor.gd`

```gdscript
extends Control

# Seletor de fases: só deixa entrar nas fases liberadas.
# Uma fase é liberada quando o jogador pega todas as chaves da fase anterior
# e passa pela porta de saída.

@onready var botoes : Array = $VBoxContainer/fases.get_children()
@onready var info : Label = $VBoxContainer/info

func _ready() -> void:
	controladorFases.tocarMusica(1.0)
	for i in botoes.size():
		botoes[i].focus_entered.connect(_mostrar_info.bind(i + 1))
		botoes[i].mouse_entered.connect(_mostrar_info.bind(i + 1))
	_atualizar_botoes()

func _atualizar_botoes() -> void:
	var primeiro_livre : Button = null
	for i in botoes.size():
		var idFase := i + 1
		var botao : Button = botoes[i]
		var liberada := controladorFases.estaDesbloqueada(idFase)
		botao.disabled = not liberada
		botao.text = str(idFase) if liberada else "X"
		if controladorFases.estaCompletada(idFase):
			botao.text = "%d*" % idFase
		if liberada:
			primeiro_livre = botao
	info.text = "Pegue as chaves para liberar a próxima fase"
	if primeiro_livre:
		primeiro_livre.grab_focus()

func _mostrar_info(idFase : int) -> void:
	var dados := controladorFases.carregarDados(idFase)
	if not dados:
		return
	if controladorFases.estaDesbloqueada(idFase):
		var estado := " (completa)" if controladorFases.estaCompletada(idFase) else ""
		info.text = "%d - %s%s" % [idFase, dados.nomeFase, estado]
	else:
		info.text = "%d - Bloqueada: termine a fase %d" % [idFase, idFase - 1]

func _abrir(idFase : int) -> void:
	if controladorFases.estaDesbloqueada(idFase):
		controladorFases.call_deferred("iniciarFase", idFase)

func _on_voltar_pressed() -> void:
	controladorFases.faseCarregada = null
	controladorFases.idFaseAtual = -1
	get_tree().change_scene_to_file("res://principal.tscn")

func _on_apagar_pressed() -> void:
	controladorFases.apagarProgresso()
	_atualizar_botoes()

func _on_1_pressed() -> void:
	_abrir(1)

func _on_button_2_pressed() -> void:
	_abrir(2)

func _on_button_3_pressed() -> void:
	_abrir(3)

func _on_button_4_pressed() -> void:
	_abrir(4)

func _on_button_5_pressed() -> void:
	_abrir(5)
```

### `scripts/combate/hit_box.gd`

```gdscript
# Componentes
class_name HitBox 
extends Area2D

signal hit_registered (hurtbox: HurtBox)

@export var damage: int = 1
@export var knockback_force: float = 500.0
@export var knockback_upward: float = 200.0

func _ready() -> void:
	self.area_entered.connect(_on_area_entered)

func _on_area_entered(area: Area2D) -> void:
	if area is HurtBox:
		# Não permite que o personagem atinja a si mesmo
		var meu_dono = owner if owner else get_parent()
		var outro_dono = area.owner if area.owner else area.get_parent()
		if meu_dono == outro_dono:
			return

		# Evita fogo amigo entre inimigos
		if meu_dono and outro_dono:
			if meu_dono.is_in_group("inimigos") and outro_dono.is_in_group("inimigos"):
				return

		var direction: float = sign(area.global_position.x - global_position.x)

		if direction == 0:
			direction = 1.0
			
		var final_knockback: Vector2 = Vector2(direction * knockback_force, -knockback_upward)
		area.take_damage(damage, final_knockback)
		hit_registered.emit(area)
```

### `scripts/combate/hurt_box.gd`

```gdscript
# Componentes
class_name HurtBox
extends Area2D

signal damage_received(amount: int, knockback: Vector2)

func take_damage(amount: int, knockback: Vector2 = Vector2.ZERO) -> void:
	damage_received.emit(amount, knockback)
```

### `scripts/controladorFases.gd`

```gdscript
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
```

### `scripts/dadosFase.gd`

```gdscript
class_name dadosFase
extends Resource

# Classe usada para definir a informação de cada fase no array

@export var idFase : int
@export var nomeFase : String
@export var faseCompletada : bool
@export var faseDesbloqueada : bool
```

### `scripts/fase.gd`

```gdscript
class_name fase
extends Node

# Atrela uma fase a um id

@export var idFase : int
var dadoFase : dadosFase

func _ready() -> void:
	dadoFase = controladorFases.carregarDados(idFase)
```

### `scripts/fase_jogavel.gd`

```gdscript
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
```

### `scripts/hud_fase.gd`

```gdscript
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
```

### `scripts/itens/cherry.gd`

```gdscript
extends CollectibleItem
class_name Cherry

signal jogador_recuperacao(body: Node2D)

var coletado: bool = false

func _ready() -> void:
	super._ready()
	add_to_group("coletaveis")

func _on_body_entered(body: Node2D) -> void:
	if coletado:
		return
	if body is Player:
		coletado = true
		jogador_recuperacao.emit(body)
		Sons.tocar("cereja", 0.05)
		_collect()
```

### `scripts/itens/gem.gd`

```gdscript
extends CollectibleItem
class_name Gem

signal diamante_coletado(pontos: int)

var coletado: bool = false

func _ready() -> void:
	super._ready()
	add_to_group("diamantes")
	add_to_group("coletaveis")

func _on_body_entered(body: Node2D) -> void:
	if coletado:
		return
	if body is Player:
		coletado = true
		diamante_coletado.emit(score_value)
		Sons.tocar("gema", 0.05)
		_collect()

func _collect() -> void:
	set_deferred("monitoring", false)
	set_deferred("monitorable", false)
	super._collect()
```

### `scripts/itens/item_base.gd`

```gdscript
extends Area2D
# Usar class_name para permitir que outros scripts herdem deste
class_name CollectibleItem

@onready var anim: AnimatedSprite2D = $anim

# Exportar essa variável permite definir valores diferentes (pontos) para cada item. Exemplo cherry = 1, gem = 5
@export var score_value: int = 1

func _ready() -> void:
	# Conectar os sinais nativos via código
	body_entered.connect(_on_body_entered)
	anim.animation_finished.connect(_on_animation_finished)

func _on_body_entered(_body: Node2D) -> void:
	# Evita que o player colete o mesmo item duas vezes no mesmo frame$
	_collect()

# Usamos uma função própria que poderá ser estendida/modificada se necessário
func _collect() -> void:
	anim.play("collect")
	# Futuramente, a lógica de som e envio de pontuação para o HUD entrará aqui

func _on_animation_finished() -> void:
	# Quando a animação de coleta acabar, remove o item da árvore
	if anim.animation == "collect":
		queue_free()
```

### `scripts/menu.gd`

```gdscript
class_name menuPrincipal
extends Control

# Controla o menu principal

# Botões
func _on_jogar_pressed() -> void:
	controladorFases.carregarFase(0)
	desativar()
func _on_sair_pressed() -> void:
	get_tree().quit()

# Tela de créditos (nó Menu/Creditos na cena principal)
func _on_creditos_pressed() -> void:
	$Creditos.show()
	$Creditos/Voltar.grab_focus()
func _on_voltar_creditos_pressed() -> void:
	$Creditos.hide()
	$VBoxContainer/creditos.grab_focus()

# Funções para controlar o menu
func desativar() -> void:
	hide()
	set_process(false)
	set_physics_process(false)
	set_process_unhandled_input(false)
	set_process_input(false)
func ativar() -> void:
	show()
	set_process(true)
	set_physics_process(true)
	set_process_unhandled_input(true)
	set_process_input(true)
```

### `scripts/objetos/chave.gd`

```gdscript
class_name Chave
extends Area2D

# Chave coletável (cena: prefabs/chave.tscn).
# A fase precisa de todas as chaves para destrancar a porta de saída.
# idChave deve ser diferente em cada chave da mesma fase.

signal chave_coletada(chave: Chave)

const FEEDBACK := preload("res://prefabs/feedback/feedback.tscn")

@export var idChave: int = 0

var coletada: bool = false
var _tempo: float = 0.0

@onready var _sprite: Sprite2D = $Sprite2D

func _process(delta: float) -> void:
	# Flutua e "gira" (achata no eixo X) para parecer uma chave mágica
	_tempo += delta
	_sprite.position.y = sin(_tempo * 3.0) * 2.0
	_sprite.scale.x = cos(_tempo * 2.5)

func _on_body_entered(body: Node2D) -> void:
	if coletada or not body.is_in_group("player"):
		return
	coletada = true
	Sons.tocar("chave")
	var feedback := FEEDBACK.instantiate()
	get_parent().add_child(feedback)
	feedback.global_position = global_position
	chave_coletada.emit(self)
	queue_free()
```

### `scripts/objetos/checkpoint.gd`

```gdscript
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
```

### `scripts/objetos/chefe.gd`

```gdscript
extends "res://scripts/personagens/opossum.gd"

# Chefe da fase final: um gambá gigante. Patrulha a arena e, de tempos em tempos,
# pisca e faz uma investida rápida na direção do jogador. Com metade da vida fica
# furioso (mais rápido e investe com mais frequência). Ao morrer libera uma chave.

signal vida_mudou(atual: int, maximo: int)
signal derrotado(posicao: Vector2)

@export var velocidade_investida: float = 170.0
@export var intervalo_investida: float = 2.6
@export var duracao_investida: float = 1.1

var _velocidade_base: float = 0.0
var _cronometro: float = 0.0
var _investindo: bool = false
var _preparando: bool = false
var _furioso: bool = false

func _ready() -> void:
	super._ready()
	_velocidade_base = speed
	patrol_distance = 100000.0

func _physics_process(delta: float) -> void:
	if state == State.PATROL and not _investindo and not _preparando:
		_cronometro += delta
		if _cronometro >= intervalo_investida:
			_preparar_investida()
	super._physics_process(delta)

func _preparar_investida() -> void:
	_preparando = true
	_cronometro = 0.0
	state = State.IDLE
	var piscar := create_tween()
	for i in 3:
		piscar.tween_property(anim, "modulate", Color(1.0, 1.0, 0.3), 0.08)
		piscar.tween_property(anim, "modulate", Color.WHITE, 0.08)
	await piscar.finished
	_preparando = false
	if state != State.IDLE:
		return

	var jogador := get_tree().get_first_node_in_group("player") as Node2D
	if jogador:
		var lado := signi(int(jogador.global_position.x - global_position.x))
		if lado != 0:
			direction = lado
	Sons.tocar("chefe_investida")
	speed = velocidade_investida * (1.3 if _furioso else 1.0)
	_investindo = true
	change_state(State.PATROL)
	await get_tree().create_timer(duracao_investida).timeout
	_investindo = false
	speed = _velocidade_base * (1.5 if _furioso else 1.0)

func _on_damage_received(amount: int, knockback: Vector2) -> void:
	if state == State.DIE or state == State.HURT:
		return
	super._on_damage_received(amount, knockback)
	vida_mudou.emit(maxi(health, 0), max_health)
	if not _furioso and health > 0 and health <= max_health / 2:
		_furioso = true
		intervalo_investida *= 0.6
		speed = _velocidade_base * 1.5
		anim.self_modulate = Color(1.0, 0.55, 0.55)

func die() -> void:
	Sons.tocar("chefe_derrotado")
	derrotado.emit(global_position)
	super.die()
```

### `scripts/objetos/escada.gd`

```gdscript
@tool
class_name Escada
extends Area2D

@export var altura: float = 64.0:
	set(valor):
		altura = maxf(16.0, valor)
		_atualizar_dimensoes()

@onready var sprite: Sprite2D = $sprite
@onready var collision: CollisionShape2D = $collision

func _ready() -> void:
	# Layer 0 (não colide como parede sólida), Mask 2 (detecta o jogador)
	collision_layer = 0
	collision_mask = 2
	
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)
	if not body_exited.is_connected(_on_body_exited):
		body_exited.connect(_on_body_exited)
		
	_atualizar_dimensoes()

func _atualizar_dimensoes() -> void:
	if not sprite:
		sprite = get_node_or_null("sprite")
	if not collision:
		collision = get_node_or_null("collision")
		
	if sprite:
		sprite.texture_repeat = CanvasItem.TEXTURE_REPEAT_ENABLED
		sprite.centered = false
		sprite.position = Vector2(-8, 0) # Centraliza em X (origem no topo centro)
		sprite.region_enabled = true
		sprite.region_rect = Rect2(0, 0, 16, altura)
		
	if collision:
		if not collision.shape or not (collision.shape is RectangleShape2D):
			collision.shape = RectangleShape2D.new()
		elif not Engine.is_editor_hint():
			collision.shape = collision.shape.duplicate()
			
		var rect_shape: RectangleShape2D = collision.shape
		rect_shape.size = Vector2(14, altura)
		collision.position = Vector2(0, altura / 2.0)

func _on_body_entered(body: Node2D) -> void:
	if body.has_method("entrar_na_escada"):
		body.entrar_na_escada(self)

func _on_body_exited(body: Node2D) -> void:
	if body.has_method("sair_da_escada"):
		body.sair_da_escada(self)
```

### `scripts/objetos/espinho.gd`

```gdscript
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
```

### `scripts/objetos/moving_plataform.gd`

```gdscript
@tool
extends AnimatableBody2D

@export var speed: float = 80.0
@export var distance: float = 128

@export var direction: Vector2 = Vector2.RIGHT
@export var wait_time: float = 0.0
@export var loop: bool = true

var _origin: Vector2
var _destination: Vector2 
var _forward := true 
var _waiting := false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_origin = global_position 
	_destination = _origin + direction.normalized() * distance
	#Direction(1,0) = horizontal, (0,-1) = vertical e (1,-1) = diagonal
	
	queue_redraw()

func _physics_process(delta: float) -> void:
	if Engine.is_editor_hint(): # para os tools ficar so no editor
		return
	
	if _waiting:
		return
		
	var target := _destination if _forward else _origin
	
	global_position = global_position.move_toward(target, speed * delta)
	
	if global_position == target: 
		if not loop: # se voce quiser que ela pare
			return
			
		if wait_time > 0:
			_wait()
		else:
			_forward = !_forward #Togul vai e volta da plataforma
	if Engine.is_editor_hint():
		queue_redraw()

func _wait() -> void:
	_waiting = true
	
	await get_tree().create_timer(wait_time).timeout
	
	_waiting = false
	_forward = !_forward

func _draw() -> void:
	if not Engine.is_editor_hint():
		return
		
	var dir := direction.normalized()
	var target := dir * distance
	
	# Metodos da funçao _draw
	draw_dashed_line(Vector2.ZERO, target, Color(0.537, 0.118, 0.0, 0.8), 2.0, 6.0)
	draw_circle(Vector2.ZERO, 5.0, Color(0.111, 0.462, 0.506, 1.0))
	
	draw_circle(target, 7.0, Color(0.537, 0.118, 0.0, 1.0))
	
	var cross_size := 10.0
	draw_line(target + Vector2(-cross_size, 0), target + Vector2(cross_size, 0), Color(0.537, 0.118, 0.0, 1.0))
	draw_line(target + Vector2(0, -cross_size), target + Vector2(0, cross_size), Color(0.537, 0.118, 0.0, 1.0))
```

### `scripts/objetos/placa_tutorial.gd`

```gdscript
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
```

### `scripts/objetos/plataforma_cai.gd`

```gdscript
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
```

### `scripts/objetos/porta_trancada.gd`

```gdscript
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
```

### `scripts/objetos/zona_morte.gd`

```gdscript
class_name ZonaMorte
extends Area2D

# Área que mata o jogador na hora (água do pântano, lava, queda no abismo).
# O tamanho é o CollisionShape2D filho, ajustado na cena da fase.

func _on_body_entered(body: Node2D) -> void:
	if body is Player and body.current_state != Player.State.DIE:
		body.invulneravel = false
		body.perder_vida(body.vida_atual)
```

### `scripts/personagens/eagle.gd`

```gdscript
extends CharacterBody2D

signal jogadorDano(body: Node2D)

enum MovementPattern {
	VERTICAL,      # Sobe e desce (clássico do Sunny Land)
	HORIZONTAL,    # Voa da esquerda para a direita e vice-versa
	SINE_HORIZONTAL, # Voa na horizontal oscilando suavemente em onda (senoidal)
	STATIONARY     # Flutua parado no lugar com oscilação suave
}

enum State { PATROL, DIVE, RETURNING, HURT, DIE }

@export_group("Movimentação de Voo")
@export var movement_pattern: MovementPattern = MovementPattern.VERTICAL
@export var speed: float = 60.0
@export var patrol_distance: float = 80.0
@export var wave_frequency: float = 3.0 # Frequência da oscilação da onda
@export var wave_amplitude: float = 12.0 # Amplitude da oscilação da onda

@export_group("Ataque de Mergulho (Dive)")
@export var can_dive: bool = true # Se verdadeiro, mergulha no jogador ao detectá-lo
@export var dive_speed: float = 160.0
@export var return_speed: float = 80.0
@export var dive_cooldown: float = 2.0

@export_group("Combate")
@export var max_health: int = 1

var health: int
var state: State = State.PATROL
var start_position: Vector2
var direction: int = 1 # 1 para baixo / direita, -1 para cima / esquerda
var time_passed: float = 0.0
var dive_target: Vector2 = Vector2.ZERO
var can_dive_again: bool = true

@onready var anim: AnimatedSprite2D = $Anim
@onready var hit_box: HitBox = $HitBox
@onready var hurt_box: HurtBox = $HurtBox
@onready var player_detector: Area2D = $PlayerDetector

func _ready() -> void:
	# Define como corpo flutuante (voador) para não travar na física de solo/rampa
	motion_mode = CharacterBody2D.MOTION_MODE_FLOATING
	add_to_group("inimigos")
	health = max_health
	start_position = global_position

	if hurt_box:
		hurt_box.damage_received.connect(_on_damage_received)
	if hit_box:
		hit_box.hit_registered.connect(_on_hit_registered)
	if player_detector:
		player_detector.body_entered.connect(_on_player_detected)

	anim.play("fly")

func _physics_process(delta: float) -> void:
	if state == State.DIE:
		return

	time_passed += delta

	match state:
		State.PATROL:
			_process_patrol(delta)
		State.DIVE:
			_process_dive(delta)
		State.RETURNING:
			_process_returning(delta)
		State.HURT:
			velocity = Vector2.ZERO

	move_and_slide()

	# Trata colisões imediatamente após o movimento
	_handle_collisions()

func _process_patrol(_delta: float) -> void:
	match movement_pattern:
		MovementPattern.VERTICAL:
			velocity.x = 0
			velocity.y = direction * speed

			# Limite de patrulha por distância
			if direction > 0 and global_position.y >= start_position.y + patrol_distance:
				direction = -1
			elif direction < 0 and global_position.y <= start_position.y - patrol_distance:
				direction = 1

			_orient_towards_nearest_player()

		MovementPattern.HORIZONTAL:
			velocity.x = direction * speed
			velocity.y = 0

			if direction > 0 and global_position.x >= start_position.x + patrol_distance:
				direction = -1
			elif direction < 0 and global_position.x <= start_position.x - patrol_distance:
				direction = 1

			anim.flip_h = direction > 0

		MovementPattern.SINE_HORIZONTAL:
			velocity.x = direction * speed
			var target_y = start_position.y + sin(time_passed * wave_frequency) * wave_amplitude
			velocity.y = (target_y - global_position.y) * 8.0

			if direction > 0 and global_position.x >= start_position.x + patrol_distance:
				direction = -1
			elif direction < 0 and global_position.x <= start_position.x - patrol_distance:
				direction = 1

			anim.flip_h = direction > 0

		MovementPattern.STATIONARY:
			var target_y = start_position.y + sin(time_passed * wave_frequency) * wave_amplitude
			velocity.x = 0
			velocity.y = (target_y - global_position.y) * 5.0
			_orient_towards_nearest_player()

func _handle_collisions() -> void:
	if state == State.PATROL:
		match movement_pattern:
			MovementPattern.VERTICAL:
				# Se estiver descendo e tocar no chão ou obstáculo abaixo, vira para cima imediatamente
				if direction > 0 and (is_on_floor() or _has_collision_below()):
					direction = -1
					velocity.y = -speed
				# Se estiver subindo e tocar no teto ou obstáculo acima, vira para baixo imediatamente
				elif direction < 0 and (is_on_ceiling() or _has_collision_above()):
					direction = 1
					velocity.y = speed

			MovementPattern.HORIZONTAL, MovementPattern.SINE_HORIZONTAL:
				# Se colidir lateralmente com uma parede, vira de direção
				if is_on_wall() or _has_collision_horizontal():
					direction *= -1
					velocity.x = direction * speed

	elif state == State.DIVE:
		# Se tocar no chão, parede ou teto durante o mergulho, cancela o mergulho e retorna
		if is_on_floor() or is_on_wall() or is_on_ceiling() or get_slide_collision_count() > 0:
			state = State.RETURNING
			velocity = Vector2.ZERO

	elif state == State.RETURNING:
		# Se bater em algo durante o retorno à base
		if is_on_ceiling() or is_on_wall() or is_on_floor():
			state = State.PATROL
			_start_dive_cooldown()

func _has_collision_below() -> bool:
	for i in range(get_slide_collision_count()):
		var col = get_slide_collision(i)
		if col.get_normal().y < -0.3:
			return true
	return false

func _has_collision_above() -> bool:
	for i in range(get_slide_collision_count()):
		var col = get_slide_collision(i)
		if col.get_normal().y > 0.3:
			return true
	return false

func _has_collision_horizontal() -> bool:
	for i in range(get_slide_collision_count()):
		var col = get_slide_collision(i)
		if abs(col.get_normal().x) > 0.5:
			return true
	return false

func _process_dive(_delta: float) -> void:
	var to_target = dive_target - global_position
	var dist = to_target.length()

	if to_target.x != 0:
		anim.flip_h = to_target.x > 0

	if dist < 12.0:
		state = State.RETURNING
		velocity = Vector2.ZERO
	else:
		velocity = to_target.normalized() * dive_speed

func _process_returning(_delta: float) -> void:
	var to_start = start_position - global_position
	var dist = to_start.length()

	if to_start.x != 0:
		anim.flip_h = to_start.x > 0

	if dist < 8.0:
		global_position = start_position
		velocity = Vector2.ZERO
		state = State.PATROL
		_start_dive_cooldown()
	else:
		velocity = to_start.normalized() * return_speed

func _orient_towards_nearest_player() -> void:
	var player = _get_player()
	if player:
		anim.flip_h = (player.global_position.x > global_position.x)

func _get_player() -> Node2D:
	var p = get_tree().get_first_node_in_group("player")
	if not p:
		p = get_tree().get_first_node_in_group("jogador")
	return p

func _on_player_detected(body: Node2D) -> void:
	if not can_dive or not can_dive_again:
		return
	if state != State.PATROL:
		return

	if body.is_in_group("player") or body.is_in_group("jogador"):
		dive_target = body.global_position
		state = State.DIVE
		can_dive_again = false
		Sons.tocar_em("mergulho", global_position, 0.05)

func _start_dive_cooldown() -> void:
	await get_tree().create_timer(dive_cooldown).timeout
	can_dive_again = true

func _on_damage_received(amount: int, knockback: Vector2) -> void:
	if state == State.DIE or state == State.HURT:
		return

	health -= amount

	if health <= 0:
		die()
	else:
		state = State.HURT
		velocity = knockback if knockback != Vector2.ZERO else Vector2.ZERO
		var tween = create_tween()
		tween.tween_property(anim, "modulate", Color(1.0, 0.2, 0.2), 0.1)
		tween.tween_property(anim, "modulate", Color.WHITE, 0.1)
		await tween.finished
		if state == State.HURT:
			state = State.PATROL

func die() -> void:
	Sons.tocar_em("inimigo_derrotado", global_position, 0.1)
	state = State.DIE
	velocity = Vector2.ZERO

	set_collision_layer_value(3, false)
	set_collision_mask_value(1, false)
	set_collision_mask_value(2, false)
	if hit_box:
		hit_box.set_deferred("monitoring", false)
		hit_box.set_deferred("monitorable", false)
	if hurt_box:
		hurt_box.set_deferred("monitoring", false)
		hurt_box.set_deferred("monitorable", false)
	if player_detector:
		player_detector.set_deferred("monitoring", false)

	if anim.sprite_frames.has_animation("death"):
		anim.play("death")
		await anim.animation_finished
	else:
		var tween = create_tween()
		tween.tween_property(anim, "modulate:a", 0.0, 0.25)
		await tween.finished

	queue_free()

func _on_hit_registered(target_hurtbox: HurtBox) -> void:
	if state == State.DIE or state == State.HURT:
		return
	var target = target_hurtbox.owner
	if target:
		jogadorDano.emit(target)
```

### `scripts/personagens/frog.gd`

```gdscript
extends CharacterBody2D

signal jogadorDano(body: Node2D)

enum State { IDLE, JUMP, HURT, DIE }
var state: State = State.IDLE

@export_group("Movimentação do Sapo")
@export var speed: float = 120.0
@export var jump_force: float = -340.0
@export var jump_cooldown: float = 1.8
@export var random_jump_delay: float = 0.4
@export var turn_on_wall: bool = true
@export var avoid_cliffs: bool = false
@export var min_jumps_per_side: int = 2
@export var max_jumps_per_side: int = 3
@export var track_player: bool = false

@export_group("Combate")
@export var max_health: int = 2

var health: int
@export var direction: int = -1 # -1 = esquerda, 1 = direita

var jumps_in_current_direction: int = 0
var target_jumps: int = 2

@onready var anim: AnimatedSprite2D = $Anim
@onready var timer: Timer = $Timer
@onready var hit_box: HitBox = $HitBox
@onready var hurt_box: HurtBox = $HurtBox
@onready var floor_detector: RayCast2D = $FloorDetector

func _ready() -> void:
	add_to_group("inimigos")
	health = max_health
	_pick_new_target_jumps()

	if hurt_box:
		hurt_box.damage_received.connect(_on_damage_received)
	if hit_box:
		hit_box.hit_registered.connect(_on_hit_registered)

	timer.timeout.connect(_on_timer_timeout)
	_reset_timer()

	anim.play("idle")

func _physics_process(delta: float) -> void:
	if state == State.DIE:
		move_and_slide()
		return

	# Aplica gravidade
	if not is_on_floor():
		velocity += get_gravity() * delta

	match state:
		State.IDLE:
			velocity.x = 0.0
			if is_on_floor() and anim.animation != "idle":
				anim.play("idle")

		State.JUMP:
			# Garante que o impulso para frente seja contínuo durante todo o pulo
			velocity.x = direction * speed

			# Animações de salto e queda conforme a velocidade vertical
			if velocity.y < 0.0:
				if anim.animation != "jump":
					anim.play("jump")
			else:
				if anim.animation != "fall":
					anim.play("fall")

			# Aterrissagem no chão (APENAS quando estiver caindo: velocity.y >= 0)
			# Isso evita que o sapo aterraterrisse no exato frame em que sai do chão
			if is_on_floor() and velocity.y >= 0.0:
				state = State.IDLE
				velocity.x = 0.0
				anim.play("idle")
				_reset_timer()

				# Contabiliza o pulo concluído nesta direção
				jumps_in_current_direction += 1
				if jumps_in_current_direction >= target_jumps:
					direction *= -1
					_pick_new_target_jumps()

		State.HURT:
			velocity.x = 0.0

	# Atualiza orientação do sprite (no SunnyLand o sprite base olha para a esquerda)
	anim.flip_h = direction > 0

	# Posiciona o sensor de abismo à frente da direção atual
	if floor_detector:
		floor_detector.position.x = direction * 14.0

	# Se bater em uma parede durante o salto ou no chão, inverte a direção e resorteia a quantidade
	if turn_on_wall and is_on_wall():
		direction *= -1
		_pick_new_target_jumps()
		if state == State.JUMP:
			velocity.x = direction * speed

	move_and_slide()

func _on_timer_timeout() -> void:
	if state != State.IDLE:
		return

	# Rastrear o jogador se a opção estiver ativada
	if track_player:
		var player = get_tree().get_first_node_in_group("player")
		if not player:
			player = get_tree().get_first_node_in_group("jogador")
		if player:
			var dir_to_player = sign(player.global_position.x - global_position.x)
			if dir_to_player != 0:
				direction = int(dir_to_player)

	# Se configurado para evitar abismo, vira antes de pular se não houver chão
	# no ponto onde o sapo vai pousar
	if avoid_cliffs and not _tem_chao_no_pouso(direction):
		direction *= -1
		_pick_new_target_jumps()
		# Se também não houver chão do outro lado, fica parado esperando
		if not _tem_chao_no_pouso(direction):
			_reset_timer()
			return

	pular()

# Calcula onde o pulo termina (tempo de voo * velocidade) e procura chão ali
func _tem_chao_no_pouso(dir: int) -> bool:
	var gravidade: float = get_gravity().y if get_gravity().y > 0.0 else 980.0
	var tempo_voo: float = 2.0 * absf(jump_force) / gravidade
	var origem := global_position + Vector2(dir * (speed * tempo_voo + 10.0), -8.0)
	var consulta := PhysicsRayQueryParameters2D.create(origem, origem + Vector2(0, 40), 1)
	return not get_world_2d().direct_space_state.intersect_ray(consulta).is_empty()

func pular() -> void:
	state = State.JUMP
	velocity.y = jump_force
	velocity.x = direction * speed
	anim.play("jump")

func _pick_new_target_jumps() -> void:
	target_jumps = randi_range(min_jumps_per_side, max_jumps_per_side)
	jumps_in_current_direction = 0

func _reset_timer() -> void:
	var variation = randf_range(-random_jump_delay, random_jump_delay)
	timer.wait_time = max(0.5, jump_cooldown + variation)
	timer.start()

func _on_damage_received(amount: int, knockback: Vector2) -> void:
	if state == State.DIE or state == State.HURT:
		return

	health -= amount
	if health <= 0:
		die()
	else:
		state = State.HURT
		velocity.x = 0.0
		if knockback != Vector2.ZERO:
			velocity = knockback
		var tween = create_tween()
		tween.tween_property(anim, "modulate", Color(1.0, 0.2, 0.2), 0.1)
		tween.tween_property(anim, "modulate", Color.WHITE, 0.1)
		await tween.finished
		if state == State.HURT:
			state = State.IDLE
			anim.play("idle")
			_reset_timer()

func die() -> void:
	Sons.tocar_em("inimigo_derrotado", global_position, 0.1)
	state = State.DIE
	velocity = Vector2.ZERO
	timer.stop()

	# Desativa colisões para não interferir após morrer
	set_collision_layer_value(3, false)
	set_collision_mask_value(1, false)
	set_collision_mask_value(2, false)
	if hit_box:
		hit_box.set_deferred("monitoring", false)
		hit_box.set_deferred("monitorable", false)
	if hurt_box:
		hurt_box.set_deferred("monitoring", false)
		hurt_box.set_deferred("monitorable", false)

	# Efeito de morte do Sunny Land
	if anim.sprite_frames.has_animation("death"):
		anim.play("death")
		await anim.animation_finished
	else:
		var tween = create_tween()
		tween.tween_property(anim, "modulate:a", 0.0, 0.25)
		await tween.finished

	queue_free()

func _on_hit_registered(target_hurtbox: HurtBox) -> void:
	if state == State.DIE or state == State.HURT:
		return
	var target = target_hurtbox.owner
	if target:
		jogadorDano.emit(target)
```

### `scripts/personagens/opossum.gd`

```gdscript
extends CharacterBody2D

signal jogadorDano(body: Node2D)

@onready var anim: AnimatedSprite2D = $Anim
@onready var hurt_box: HurtBox = $HurtBox
@onready var hit_box: HitBox = $HitBox

@export_group("Enemy Properties")
@export var speed: float = 100.0
@export var patrol_distance: float = 200.0
@export var max_health: int = 3
@export var turn_on_wall: bool = true
@export var evitar_abismo: bool = true # Vira ao chegar na beirada de uma plataforma
@export var sonda_abismo: Vector2 = Vector2(14.0, 28.0) # Distância à frente e para baixo do raio de abismo

enum State { IDLE, PATROL, HURT, DIE }
var state: State = State.PATROL

var health: int
@export var direction: int = -1
var turn_start_x: float = 0.0

func _ready() -> void:
	add_to_group("inimigos")
	health = max_health
	turn_start_x = global_position.x
	if hurt_box:
		hurt_box.damage_received.connect(_on_damage_received)
	if hit_box:
		hit_box.hit_registered.connect(_on_hit_registered)

	floor_snap_length = 8.0
	floor_constant_speed = true
	floor_stop_on_slope = true

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	match state:
		State.PATROL:
			velocity.x = speed * direction
		State.HURT, State.IDLE, State.DIE:
			velocity.x = 0

	move_and_slide()

	if state == State.PATROL:
		# Vira imediatamente se colidir com uma parede na direção em que está andando
		var hit_wall := false
		if turn_on_wall and is_on_wall():
			var wall_normal := get_wall_normal()
			if (direction > 0 and wall_normal.x < -0.1) or (direction < 0 and wall_normal.x > 0.1):
				hit_wall = true
				turn()

		# Vira antes de cair de uma plataforma
		if not hit_wall and evitar_abismo and is_on_floor() and not _tem_chao_a_frente():
			hit_wall = true
			turn()

		# Vira quando atingir a quantidade de pixels andados na direção atual
		if not hit_wall:
			var distance_walked := (global_position.x - turn_start_x) * direction
			if distance_walked >= patrol_distance:
				turn()

	# Orientação do sprite (olha para a esquerda por padrão)
	anim.flip_h = direction > 0

# Lança um raio para baixo logo à frente do inimigo procurando chão
func _tem_chao_a_frente() -> bool:
	var origem := global_position + Vector2(direction * sonda_abismo.x, 0.0)
	var consulta := PhysicsRayQueryParameters2D.create(origem, origem + Vector2(0, sonda_abismo.y), 1)
	return not get_world_2d().direct_space_state.intersect_ray(consulta).is_empty()

func turn() -> void:
	direction *= -1
	velocity.x = speed * direction
	turn_start_x = global_position.x

func _on_damage_received(amount: int, knockback: Vector2) -> void:
	# Ignora se já estiver morto ou em animação de dano (I-Frames)
	if state == State.DIE or state == State.HURT:
		return

	health -= amount

	if knockback != Vector2.ZERO:
		velocity = knockback
	velocity.y = 0

	if health <= 0:
		die()
	else:
		change_state(State.HURT)

func die() -> void:
	Sons.tocar_em("inimigo_derrotado", global_position, 0.1)
	change_state(State.DIE)
	velocity = Vector2.ZERO

	# Desativa colisões para não interferir após morrer
	set_collision_layer_value(3, false)
	set_collision_mask_value(1, false)
	set_collision_mask_value(2, false)
	if hit_box:
		hit_box.set_deferred("monitoring", false)
		hit_box.set_deferred("monitorable", false)
	if hurt_box:
		hurt_box.set_deferred("monitoring", false)
		hurt_box.set_deferred("monitorable", false)

	# Efeito de morte com fade out
	if anim.sprite_frames.has_animation("death"):
		anim.play("death")
		await anim.animation_finished
	else:
		anim.play("hurt")
		var tween = create_tween()
		tween.tween_property(anim, "modulate:a", 0.0, 0.35)
		await tween.finished

	queue_free()

func change_state(new_state: State) -> void:
	state = new_state

	match state:
		State.PATROL:
			anim.play("move")
			turn_start_x = global_position.x
		State.HURT:
			velocity.x = 0
			anim.play("hurt")
			# Pisca em vermelho no hit
			var tween = create_tween()
			tween.tween_property(anim, "modulate", Color(1.0, 0.2, 0.2), 0.1)
			tween.tween_property(anim, "modulate", Color.WHITE, 0.1)
			await get_tree().create_timer(0.3).timeout
			if state == State.HURT:
				change_state(State.PATROL)
		State.DIE:
			velocity.x = 0

func _on_hit_registered(target_hurtbox: HurtBox) -> void:
	if state == State.DIE or state == State.HURT:
		return
	var target = target_hurtbox.owner
	if target:
		jogadorDano.emit(target)
```

### `scripts/personagens/player.gd`

```gdscript
class_name Player
extends CharacterBody2D

# Emitido quando o jogador perde todas as vidas (usado pela tela de game over)
signal morreu

@onready var anim: AnimatedSprite2D = $anim
@onready var remote_transform_2d: RemoteTransform2D = $RemoteTransform2D
@onready var hit_box: HitBox = $HitBox
@onready var hurt_box: HurtBox = $HurtBox

@export_group("Física de Movimentação")
@export var velocidade: float = 150.0
@export var velocidade_escalada: float = 85.0
@export var forca_pulo: float = -150.0
@export var forca_pulo_sustentado: float = -230.0 # forcaPulo - 80 do Daniel
@export var tempo_pulo_max: float = 0.25
@export var tempo_coyote: float = 0.075

@export_group("Adesão ao Chão e Rampas")
@export var rampa_snap_length: float = 12.0
@export var rampa_velocidade_constante: bool = true
@export var rampa_angulo_maximo_graus: float = 50.0

# Variáveis internas de controle do pulo e escada
var pulando: bool = false
var cronometro_pulo: float = 0.0
var cronometro_coyote: float = 0.0
var controlavel: bool = true
var escada_atual: Area2D = null

@export_group("Vida")
@export var vida_maxima: int = 3
@export var vida_atual: int = 3
var invulneravel: bool = false

enum State {IDLE, RUN, JUMP, FALL, HURT, DIE, CLIMB}
var current_state: State = State.IDLE

func _ready() -> void:
	add_to_group("jogador")
	add_to_group("player")
	vida_atual = vida_maxima

	# Conexão de sinais com o sistema modular de combate
	if hurt_box and not hurt_box.damage_received.is_connected(_on_damage_received):
		hurt_box.damage_received.connect(_on_damage_received)
	if hit_box and not hit_box.hit_registered.is_connected(_on_feet_hitbox_hit):
		hit_box.hit_registered.connect(_on_feet_hitbox_hit)

	# Vincula a câmera principal se ela existir no grupo
	if is_inside_tree() and get_tree():
		var camera = get_tree().get_first_node_in_group("main_camera")
		if camera and remote_transform_2d:
			remote_transform_2d.remote_path = camera.get_path()

	# Configuração de adesão firme a rampas/barrancos (evita quicar na descida)
	floor_snap_length = rampa_snap_length
	floor_constant_speed = rampa_velocidade_constante
	floor_max_angle = deg_to_rad(rampa_angulo_maximo_graus)
	floor_stop_on_slope = true

func _physics_process(delta: float) -> void:
	if not controlavel:
		if current_state == State.DIE:
			velocity = Vector2.ZERO
		move_and_slide()
		return

	# Queda no abismo / fora dos limites da fase
	if global_position.y > 600 and current_state != State.DIE:
		perder_vida(vida_atual)
		return

	if escada_atual:
		var eixo_v := Input.get_axis("up", "down")
		# Pressionar para cima ou para baixo inicia a escalada
		if current_state != State.CLIMB:
			if eixo_v < -0.2:
				current_state = State.CLIMB
			elif eixo_v > 0.2 and not is_on_floor():
				current_state = State.CLIMB

		if current_state == State.CLIMB:
			pulando = false
			cronometro_pulo = 0.0
			cronometro_coyote = 0.0

			# Pulo para soltar da escada
			if Input.is_action_just_pressed("pulo"):
				current_state = State.JUMP
				velocity.y = forca_pulo
				var dir_pulo := Input.get_axis("irEsquerda", "irDireita")
				if dir_pulo != 0.0:
					velocity.x = dir_pulo * velocidade
				pulando = true
				Sons.tocar("pulo", 0.08)
			else:
				velocity.y = eixo_v * velocidade_escalada
				var eixo_h := Input.get_axis("irEsquerda", "irDireita")
				if eixo_h != 0.0:
					velocity.x = eixo_h * (velocidade * 0.4)
				else:
					velocity.x = 0.0
					# Centraliza suavemente no eixo X da escada
					global_position.x = move_toward(global_position.x, escada_atual.global_position.x, 2.0)

				# Se descer até o chão, volta ao estado normal
				if is_on_floor() and eixo_v > 0.1:
					current_state = State.IDLE

				anim.play("climb")
				if eixo_v != 0.0 or eixo_h != 0.0:
					anim.speed_scale = 1.0
				else:
					anim.pause()

			move_and_slide()
			_verificar_colisao_com_espinhos()
			return

	# Se estiver no chão, zera o cronômetro do coyote.
	# Enquanto o pulo sustentado estiver ativo, a gravidade não atua.
	if is_on_floor():
		cronometro_coyote = 0.0
	else:
		if not pulando:
			velocity += get_gravity() * delta
			cronometro_coyote += delta

	gerenciar_pulo(delta)

	# Descida de plataformas one-way
	if Input.is_action_just_pressed("baixo") and is_on_floor():
		position.y += 2

	var direcao := Input.get_axis("irEsquerda", "irDireita")
	if direcao != 0.0:
		velocity.x = direcao * velocidade
	else:
		velocity.x = move_toward(velocity.x, 0.0, velocidade)

	# Executa a movimentação física primeiro para atualizar is_on_floor() no frame atual
	move_and_slide()
	update_state(direcao)
	play_state_animation()

	# Verifica colisão com tiles que possuem o dado "dano" (espinhos)
	_verificar_colisao_com_espinhos()

func gerenciar_pulo(delta: float) -> void:
	# Pulo inicial: aciona no chão ou dentro da tolerância do Coyote Time
	if Input.is_action_just_pressed("pulo") and (is_on_floor() or cronometro_coyote < tempo_coyote):
		velocity.y = forca_pulo
		pulando = true
		cronometro_pulo = 0.0
		Sons.tocar("pulo", 0.08)

	# Pulo sustentado: enquanto mantiver o botão pressionado até o tempo limite
	elif Input.is_action_pressed("pulo") and pulando:
		velocity.y = forca_pulo_sustentado

	# Controle do limite de sustentação do pulo
	if pulando and Input.is_action_pressed("pulo") and cronometro_pulo < tempo_pulo_max:
		cronometro_pulo += delta
	else:
		pulando = false
		cronometro_pulo = 0.0

func update_state(direcao: float) -> void:
	if current_state == State.HURT or current_state == State.DIE or current_state == State.CLIMB:
		return

	if direcao > 0:
		anim.flip_h = false
	elif direcao < 0:
		anim.flip_h = true
		
	if not is_on_floor():
		if velocity.y < 0:
			current_state = State.JUMP
		else:
			current_state = State.FALL
	else:
		if direcao != 0:
			current_state = State.RUN
		else:
			current_state = State.IDLE

func play_state_animation() -> void:
	if not anim:
		return
		
	match current_state:
		State.IDLE:
			anim.play("idle")
		State.RUN:
			anim.play("run")
		State.JUMP:
			anim.play("jump")
		State.FALL:
			anim.play("fall")
		State.HURT:
			anim.play("hurt")
		State.DIE:
			anim.play("die")
		State.CLIMB:
			anim.play("climb")

func entrar_na_escada(escada: Area2D) -> void:
	escada_atual = escada

func sair_da_escada(escada: Area2D) -> void:
	if escada_atual == escada:
		escada_atual = null
		if current_state == State.CLIMB:
			current_state = State.FALL

func perder_vida(quantidade: int) -> void:
	if invulneravel or current_state == State.DIE or not controlavel:
		return
	
	invulneravel = true
	vida_atual -= quantidade
	print("Jogador perdeu vida! Vida atual: ", vida_atual, "/", vida_maxima)
	
	if vida_atual <= 0:
		vida_atual = 0
		morto()
	else:
		Sons.tocar("dano")
		current_state = State.HURT
		play_state_animation()
		if is_inside_tree() and get_tree():
			await get_tree().create_timer(0.4).timeout
		invulneravel = false
		if current_state == State.HURT:
			current_state = State.IDLE

func ganhar_vida(quantidade: int) -> void:
	if current_state == State.DIE:
		return
	vida_atual = mini(vida_atual + quantidade, vida_maxima)
	print("Jogador ganhou vida! Vida atual: ", vida_atual, "/", vida_maxima)

func morto() -> void:
	Sons.tocar("morte")
	current_state = State.DIE
	controlavel = false
	velocity = Vector2.ZERO
	if anim and anim.sprite_frames and anim.sprite_frames.has_animation("die"):
		anim.play("die")
	if is_inside_tree() and get_tree():
		await get_tree().create_timer(1.0).timeout
	visible = false
	# Se a fase tem tela de game over (alguém ouvindo o sinal), ela decide o que
	# fazer; senão a fase é recarregada direto, como antes
	if morreu.get_connections().is_empty():
		resetar()
	else:
		morreu.emit()

func resetar() -> void:
	vida_atual = vida_maxima
	visible = true
	controlavel = true
	invulneravel = false
	current_state = State.IDLE

	if controladorFases.idFaseAtual >= 0:
		controladorFases.carregarFase(controladorFases.idFaseAtual)
	elif is_inside_tree() and get_tree():
		get_tree().reload_current_scene()

func _on_damage_received(amount: int, knockback: Vector2) -> void:
	perder_vida(amount)
	if knockback != Vector2.ZERO and current_state != State.DIE:
		velocity = knockback

func _on_feet_hitbox_hit(other_hurtbox: HurtBox) -> void:
	if other_hurtbox is HurtBox:
		# Rebote ao pisar na cabeça do inimigo
		velocity.y = forca_pulo_sustentado
		Sons.tocar("pisao", 0.1)

func _verificar_colisao_com_espinhos() -> void:
	if invulneravel or current_state == State.DIE:
		return

	for i in get_slide_collision_count():
		var col = get_slide_collision(i)
		var collider = col.get_collider()
		
		# Verifica se colidiu com uma camada de mapa (TileMapLayer)
		if collider is TileMapLayer:
			# Evita erro no Terrain: verifica antes se este TileSet possui a camada "dano"
			if not collider.tile_set or not collider.tile_set.has_custom_data_layer_by_name("dano"):
				continue
				
			# Entra ligeiramente na direção do tile para capturar a célula exata
			var normal: Vector2 = col.get_normal()
			var ponto_impacto: Vector2 = col.get_position() - normal * 2.0
			var tile_pos: Vector2i = collider.local_to_map(collider.to_local(ponto_impacto))
			var tile_data: TileData = _obter_tile_data_de_camada(collider, tile_pos)
			
			if tile_data and tile_data.get_custom_data("dano"):
				perder_vida(1)
				pulando = false
				cronometro_pulo = tempo_pulo_max
				
				# Knockback inteligente de acordo com a direção do espinho:
				if normal.y > 0.5:
					# Bateu de cabeça no teto: empurra o jogador para baixo
					velocity.y = abs(forca_pulo) * 0.8
				elif normal.y < -0.5:
					# Pisou no chão: empurra o jogador para cima (knockup clássico)
					velocity.y = forca_pulo
				elif abs(normal.x) > 0.5:
					# Bateu de lado em espinho de parede: empurra horizontalmente e um pouco para cima
					velocity.x = normal.x * velocidade
					velocity.y = forca_pulo * 0.6
				else:
					velocity = normal * abs(forca_pulo)
				break

func _obter_tile_data_de_camada(layer: TileMapLayer, celula: Vector2i) -> TileData:
	# 1. Se a célula direta possui TileData (tiles 1x1 ou célula raiz do multi-tile)
	var td: TileData = layer.get_cell_tile_data(celula)
	if td:
		return td
	
	# 2. Se for parte de um multi-tile (ex: espinho com tamanho 2x2 no atlas)
	# Procura a célula de origem nos arredores da colisão
	for dy in range(-3, 4):
		for dx in range(-3, 4):
			if dx == 0 and dy == 0:
				continue
			var candidato := celula + Vector2i(dx, dy)
			var candidato_td: TileData = layer.get_cell_tile_data(candidato)
			if candidato_td:
				var src_id: int = layer.get_cell_source_id(candidato)
				if layer.tile_set.has_source(src_id):
					var src: TileSetSource = layer.tile_set.get_source(src_id)
					if src is TileSetAtlasSource:
						var atlas_coords: Vector2i = layer.get_cell_atlas_coords(candidato)
						var tam: Vector2i = src.get_tile_size_in_atlas(atlas_coords)
						if celula.x >= candidato.x and celula.x < candidato.x + tam.x \
						and celula.y >= candidato.y and celula.y < candidato.y + tam.y:
							return candidato_td
	return null
```

### `scripts/principal.gd`

```gdscript
extends Node

@export var fasesDisponiveis : Array[dadosFase]
@onready var node_2d: Node2D = $Node2D

func _ready() -> void:
	controladorFases.principal = node_2d
	controladorFases.fasesDisponiveis = fasesDisponiveis
	controladorFases.carregarProgresso()
```

### `scripts/sons.gd`

```gdscript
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
```

### `scripts/ui/pontuacao_ui.gd`

```gdscript
extends Node

@export var total_diamantes: int = 0
@export var diamantes_coletados: int = 0

@onready var label_pontuacao: Label = get_node_or_null("Ui/pontuacao/HBoxContainer/LabelPontuacao")

func _ready() -> void:
	add_to_group("controlador_pontos")

	if is_inside_tree() and get_tree():
		get_tree().node_added.connect(_on_node_added)

	# Aguarda frame para garantir que toda a árvore da fase esteja instanciada
	await get_tree().process_frame
	_inicializar_contagem()

func _inicializar_contagem() -> void:
	if not is_inside_tree() or get_tree() == null:
		return

	var diamantes = get_tree().get_nodes_in_group("diamantes")
	if total_diamantes <= 0:
		total_diamantes = diamantes.size()

	# Conecta os sinais dos diamantes existentes
	for diamante in diamantes:
		_conectar_diamante(diamante)

	atualizar_ui()
	print("HUD Diamantes carregado com sucesso! Total na fase: ", total_diamantes)

func _on_node_added(node: Node) -> void:
	if node.is_in_group("diamantes"):
		_conectar_diamante(node)

func _conectar_diamante(node: Node) -> void:
	if not is_instance_valid(node):
		return
	if node.has_signal("diamante_coletado") and not node.diamante_coletado.is_connected(_on_diamante_coletado):
		node.diamante_coletado.connect(_on_diamante_coletado)

func _on_diamante_coletado(_valor: int = 1) -> void:
	diamantes_coletados += 1
	atualizar_ui()
	print("Diamante coletado: %02d/%02d" % [diamantes_coletados, total_diamantes])

func registrar_diamante_coletado(qtd: int = 1) -> void:
	diamantes_coletados += qtd
	atualizar_ui()

func atualizar_ui() -> void:
	if not is_instance_valid(label_pontuacao):
		label_pontuacao = get_node_or_null("Ui/pontuacao/HBoxContainer/LabelPontuacao")
	
	if label_pontuacao:
		label_pontuacao.text = "%02d/%02d" % [diamantes_coletados, total_diamantes]
```

### `scripts/ui/vida.gd`

```gdscript
extends Node

var jogador: CharacterBody2D = null

var lista_pontos: Array:
	get:
		if _lista_pontos.is_empty() or _lista_pontos.has(null):
			_lista_pontos = [
				get_node_or_null("Ui/vida/HBoxContainer/ponto1"),
				get_node_or_null("Ui/vida/HBoxContainer/ponto2"),
				get_node_or_null("Ui/vida/HBoxContainer/ponto3")
			]
		return _lista_pontos
	set(val):
		_lista_pontos = val

var _lista_pontos: Array = []
var vida_anterior: int = -1

@export var cor_ativa: Color = Color.WHITE
@export var cor_perdida: Color = Color(0.25, 0.25, 0.25, 0.6)

func _ready() -> void:
	_buscar_jogador()
	var _p = lista_pontos
	_conectar_sinais_automaticos()
	if is_inside_tree() and get_tree():
		get_tree().node_added.connect(_on_node_added)

func _buscar_jogador() -> void:
	if is_inside_tree() and get_tree():
		jogador = get_tree().get_first_node_in_group("player")

func _process(_delta: float) -> void:
	# Se o jogador não existir na cena, tenta achar ele
	if not is_instance_valid(jogador):
		_buscar_jogador()
		if not is_instance_valid(jogador):
			return
	
	# Monitora se a vida atual mudou para esconder/mostrar as ponto/cereja preenchidos
	if jogador.vida_atual != vida_anterior:
		vida_anterior = jogador.vida_atual
		atualizar_vida_ui(vida_anterior)

# Função que atualiza o quanto de vida é mostrada na Ui
func atualizar_vida_ui(vida_atual: int) -> void:
	for i in range(lista_pontos.size()):
		if i < lista_pontos.size() and lista_pontos[i] and is_instance_valid(lista_pontos[i]):
			lista_pontos[i].visible = true
			if i < vida_atual:
				lista_pontos[i].modulate = cor_ativa
			else:
				lista_pontos[i].modulate = cor_perdida

# função que recebe e repassa o sinal de dano
func _on_gamba_jogador_dano(body = null) -> void:
	var alvo = body if body != null else jogador
	if alvo == null:
		_buscar_jogador()
		alvo = jogador
	if alvo and alvo.has_method("perder_vida"):
		alvo.perder_vida(1)

# função que recebe e repassa o sinal de recuperacao
func _on_cereja_jogador_recuperacao(body = null) -> void:
	var alvo = body if body != null else jogador
	if alvo == null:
		_buscar_jogador()
		alvo = jogador
	if alvo and alvo.has_method("ganhar_vida"):
		alvo.ganhar_vida(1)

func _conectar_sinais_automaticos() -> void:
	if not is_inside_tree() or get_tree() == null:
		return
	for node in get_tree().get_nodes_in_group("inimigos"):
		_conectar_se_possuir_sinal(node)
	for node in get_tree().get_nodes_in_group("coletaveis"):
		_conectar_se_possuir_sinal(node)

func _on_node_added(node: Node) -> void:
	_conectar_se_possuir_sinal(node)

func _conectar_se_possuir_sinal(node: Node) -> void:
	if not is_instance_valid(node):
		return
	if node.has_signal("jogadorDano") and not node.jogadorDano.is_connected(_on_gamba_jogador_dano):
		node.jogadorDano.connect(_on_gamba_jogador_dano)
	if node.has_signal("jogador_recuperacao") and not node.jogador_recuperacao.is_connected(_on_cereja_jogador_recuperacao):
		node.jogador_recuperacao.connect(_on_cereja_jogador_recuperacao)
```

### `tools/gerar_sons.py`

```python
"""
Gerador dos efeitos sonoros do jogo (assets próprios, feitos pela equipe).

Todos os sons são sintetizados aqui, no estilo "8 bits": ondas quadradas,
triangulares e ruído, com envelope de volume e variação de frequência.
Como são criados do zero, não dependem de licença de terceiros.

Uso (só precisa da biblioteca padrão do Python 3):
    python tools/gerar_sons.py
Os arquivos .wav são gravados em assets/sons/ (sobrescreve os existentes).
"""

import math
import os
import random
import struct
import wave

TAXA = 22050  # amostras por segundo
PASTA = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "assets", "sons")


# ---------------------------------------------------------------------------
# Osciladores (fase de 0 a 1 -> amostra de -1 a 1)
# ---------------------------------------------------------------------------
def quadrada(fase, duty=0.5):
    return 1.0 if (fase % 1.0) < duty else -1.0


def triangular(fase):
    f = fase % 1.0
    return 4.0 * f - 1.0 if f < 0.5 else 3.0 - 4.0 * f


def senoide(fase):
    return math.sin(2.0 * math.pi * fase)


class Ruido:
    """Ruído branco "amostrado" numa frequência (mais grave = mais áspero)."""

    def __init__(self, semente=1):
        self.rng = random.Random(semente)
        self.valor = 0.0
        self.ultima = -1

    def __call__(self, fase):
        passo = int(fase)
        if passo != self.ultima:
            self.ultima = passo
            self.valor = self.rng.uniform(-1.0, 1.0)
        return self.valor


# ---------------------------------------------------------------------------
# Construção de um som: lista de "notas" com frequência variando no tempo
# ---------------------------------------------------------------------------
def tom(duracao, freq_ini, freq_fim=None, onda=quadrada, volume=0.5,
        ataque=0.005, soltura=None, vibrato=0.0, vib_freq=0.0, curva=1.0):
    """Gera uma nota. A frequência desliza de freq_ini até freq_fim."""
    if freq_fim is None:
        freq_fim = freq_ini
    if soltura is None:
        soltura = duracao * 0.6
    n = int(duracao * TAXA)
    amostras = []
    fase = 0.0
    for i in range(n):
        t = i / TAXA
        p = (i / n) ** curva if n else 0.0
        freq = freq_ini + (freq_fim - freq_ini) * p
        if vibrato:
            freq *= 1.0 + vibrato * math.sin(2 * math.pi * vib_freq * t)
        fase += freq / TAXA
        # Envelope: sobe no ataque, cai na soltura
        env = 1.0
        if t < ataque:
            env = t / ataque
        resto = duracao - t
        if resto < soltura:
            env *= max(resto / soltura, 0.0)
        amostras.append(onda(fase) * env * volume)
    return amostras


def silencio(duracao):
    return [0.0] * int(duracao * TAXA)


def juntar(*partes):
    saida = []
    for p in partes:
        saida.extend(p)
    return saida


def misturar(*partes):
    n = max(len(p) for p in partes)
    saida = [0.0] * n
    for p in partes:
        for i, v in enumerate(p):
            saida[i] += v
    return saida


def arpejo(notas, duracao_nota, onda=quadrada, volume=0.4, ultima_longa=1.0):
    partes = []
    for i, f in enumerate(notas):
        d = duracao_nota * (ultima_longa if i == len(notas) - 1 else 1.0)
        partes.append(tom(d, f, onda=onda, volume=volume, soltura=d * 0.5))
    return juntar(*partes)


def salvar(nome, amostras):
    # Limita para não estourar e grava WAV mono 16 bits
    pico = max(1e-6, max(abs(a) for a in amostras))
    ganho = 0.9 / pico if pico > 0.9 else 1.0
    caminho = os.path.join(PASTA, nome + ".wav")
    with wave.open(caminho, "wb") as arq:
        arq.setnchannels(1)
        arq.setsampwidth(2)
        arq.setframerate(TAXA)
        dados = b"".join(struct.pack("<h", int(max(-1.0, min(1.0, a * ganho)) * 32767)) for a in amostras)
        arq.writeframes(dados)
    print("gerado:", os.path.relpath(caminho))


# Notas (Hz) usadas nos arpejos
DO4, MI4, SOL4 = 261.63, 329.63, 392.00
DO5, RE5, MI5, FA5, SOL5, LA5 = 523.25, 587.33, 659.25, 698.46, 783.99, 880.00
DO6, MI6, SOL6 = 1046.50, 1318.51, 1567.98


def main():
    os.makedirs(PASTA, exist_ok=True)

    # --- Jogador ---
    salvar("pulo", tom(0.16, 260, 620, onda=lambda f: quadrada(f, 0.25), volume=0.35, curva=0.6))
    salvar("dano", misturar(
        tom(0.25, 420, 110, onda=lambda f: quadrada(f, 0.5), volume=0.35),
        tom(0.18, 900, 300, onda=Ruido(3), volume=0.25),
    ))
    salvar("morte", juntar(
        tom(0.12, 600, 500, volume=0.35, soltura=0.02),
        tom(0.12, 500, 420, volume=0.35, soltura=0.02),
        tom(0.55, 420, 90, volume=0.35, vibrato=0.06, vib_freq=9),
    ))
    salvar("pisao", misturar(
        tom(0.12, 180, 70, onda=triangular, volume=0.6),
        tom(0.08, 2000, 600, onda=Ruido(5), volume=0.25),
    ))

    # --- Inimigos ---
    salvar("inimigo_derrotado", juntar(
        tom(0.06, 700, 900, volume=0.3, soltura=0.01),
        tom(0.18, 900, 200, volume=0.3),
    ))
    salvar("mergulho", tom(0.45, 1400, 350, onda=triangular, volume=0.3, ataque=0.08, curva=1.6))
    salvar("chefe_investida", misturar(
        tom(0.35, 90, 60, onda=lambda f: quadrada(f, 0.3), volume=0.35, vibrato=0.15, vib_freq=14),
        tom(0.35, 300, 120, onda=Ruido(9), volume=0.2),
    ))
    salvar("chefe_derrotado", juntar(
        misturar(tom(0.5, 200, 40, onda=Ruido(11), volume=0.4),
                 tom(0.5, 140, 50, volume=0.3)),
        arpejo([DO5, MI5, SOL5, DO6], 0.07, volume=0.3, ultima_longa=3.0),
    ))

    # --- Itens ---
    salvar("cereja", juntar(tom(0.06, MI5, volume=0.3, soltura=0.01), tom(0.14, LA5, volume=0.3)))
    salvar("gema", juntar(
        tom(0.05, SOL5, onda=lambda f: quadrada(f, 0.125), volume=0.3, soltura=0.01),
        tom(0.05, DO6, onda=lambda f: quadrada(f, 0.125), volume=0.3, soltura=0.01),
        tom(0.18, MI6, onda=lambda f: quadrada(f, 0.125), volume=0.3),
    ))
    salvar("chave", arpejo([DO5, MI5, SOL5, DO6, MI6, SOL6], 0.055, onda=triangular, volume=0.5, ultima_longa=3.0))
    salvar("checkpoint", arpejo([SOL4, DO5, MI5, SOL5], 0.08, volume=0.3, ultima_longa=2.5))

    # --- Cenário ---
    salvar("porta_trancada", juntar(
        tom(0.06, 160, 140, onda=Ruido(2), volume=0.4, soltura=0.02),
        silencio(0.04),
        tom(0.1, 130, 100, volume=0.3),
    ))
    salvar("porta_abre", juntar(
        tom(0.05, 1800, 1200, onda=Ruido(4), volume=0.3, soltura=0.02),
        arpejo([DO5, SOL5, DO6], 0.09, onda=triangular, volume=0.45, ultima_longa=2.5),
    ))
    salvar("entrar_porta", tom(0.4, 300, 900, onda=senoide, volume=0.4, vibrato=0.05, vib_freq=20))
    salvar("plataforma_treme", tom(0.35, 120, 80, onda=Ruido(7), volume=0.35, vibrato=0.3, vib_freq=25))

    # --- Interface ---
    salvar("clique", tom(0.04, 1200, 900, onda=lambda f: quadrada(f, 0.25), volume=0.25, soltura=0.02))
    salvar("pausa", juntar(tom(0.06, DO6, volume=0.25, soltura=0.02), tom(0.08, SOL5, volume=0.25)))
    salvar("fase_concluida", arpejo([DO5, MI5, SOL5, DO6, SOL5, DO6], 0.1, volume=0.35, ultima_longa=4.0))
    salvar("game_over", juntar(
        arpejo([SOL4, MI4, DO4], 0.22, onda=triangular, volume=0.5),
        tom(0.6, 196, 180, onda=triangular, volume=0.5, vibrato=0.03, vib_freq=6),
    ))


if __name__ == "__main__":
    main()
```

