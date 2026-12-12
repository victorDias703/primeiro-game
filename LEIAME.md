# SunnyLand – 5 fases com chaves

O **Game Design Document** está em `docs/GDD_SunnyLand.pdf`.

Abra no **Godot 4.7** e rode `principal.tscn` (cena principal). Jogar → seletor de fases.
O jogo abre em tela cheia na resolução do monitor (**F11** alterna para janela).

## Controles
- **A/D** ou setas: andar · **Espaço**: pular (segure para pular mais alto)
- **W/S**: subir/descer escada · **W** na porta: entrar · **S** em plataforma: descer
- **ESC**: pausa (continuar / reiniciar / seletor)

## Fases
| # | Cenário | Chaves | Inimigo principal | Novidades |
|---|---------|--------|-------------------|-----------|
| 1 | Floresta Ensolarada | 1 | Gambá lento (1 vida) | buracos pequenos |
| 2 | Pântano ao Entardecer | 2 | Sapo saltador | água, plataformas móveis, troncos |
| 3 | Caverna Sombria | 3 | Morcego | escuro com tochas, escadas, espinhos, inimigos com 2 vidas |
| 4 | Ruínas Celestes | 3 | Águia que mergulha | ilhas no céu, plataformas que caem/sobem |
| 5 | Fortaleza Vulcânica | 4 | **Chefe: Gambá Gigante** | lava, todos os inimigos no máximo; o chefe solta a última chave |

A **Fase 1 é o tutorial**: placas ensinam a andar, pular, derrotar inimigos, usar o checkpoint, pegar a chave e entrar na porta.
Ao perder as 3 vidas aparece a tela de **Game Over** (tentar de novo / seletor / menu).
O menu principal tem a tela de **Créditos** (texto em `principal.tscn` → Menu/Creditos/Rolagem/Texto).

A porta de saída fica **trancada** até pegar todas as chaves. Passando pela porta,
a próxima fase é liberada no seletor (o progresso é salvo). Cada fase tem um checkpoint.

## Como editar as fases (tudo no editor, sem código)
Cada fase é uma cena completa em `fases/1..5/fase.tscn`:
- **Mundo/Terreno** (TileMapLayer): pinte/apague o chão com o TileSet `assets/tilesets/terreno.tres`.
- **Mundo/Itens**: arraste `prefabs/chave.tscn`, `porta_trancada.tscn`, `checkpoint.tscn`,
  `placa_tutorial.tscn` (dica com texto editável no Inspetor), `espinho.tscn`, `plataforma_cai.tscn`, `moving_plataform.tscn`, `escada.tscn`, `gem.tscn`, `cherry.tscn`.
  Cada chave precisa de um **idChave** diferente (no Inspetor). O total de chaves é contado sozinho.
- **Mundo/Inimigos**: arraste `actors/opossum.tscn`, `frog.tscn`, `eagle.tscn`, `morcego.tscn`
  ou `chefe.tscn` e ajuste velocidade/vida no Inspetor (é isso que define a dificuldade).
- **Mundo/Enfeites**, **Ceu**, **Nuvens**, **Floresta**, **Ambiente** (cor/escuridão), **Camera** (limites e partículas do clima).
- No nó raiz da fase: **nomeFase** e **tom_musica**.

## Scripts (só regras, nenhum monta a fase)
- `scripts/fase_jogavel.gd` – regras da fase: chaves, porta, checkpoint, chefe, fim da fase.
- `scripts/hud_fase.gd` – interface (`prefabs/ui/hud_fase.tscn`).
- `scripts/controladorFases.gd` – carrega fases, salva progresso, chaves/checkpoint, música, tela cheia.
- `scripts/sons.gd` – efeitos sonoros (autoload **Sons**).
- `scripts/personagens/` – jogador (`player.gd`), gambá (`opossum.gd`), sapo (`frog.gd`), águia e morcego (`eagle.gd`).
- `scripts/objetos/` – chave, porta trancada, checkpoint, espinho, plataforma que cai, plataforma móvel, escada, chefe, zona mortal.
- `scripts/itens/` – item coletável base, cereja e diamante.
- `scripts/combate/` – HitBox (causa dano) e HurtBox (recebe dano).
- `scripts/ui/` – vidas e contador de diamantes.

## Organização das pastas
| Pasta | Conteúdo |
|-------|----------|
| `actors/` | cenas do jogador, inimigos e chefe |
| `prefabs/` | objetos reutilizáveis (chave, porta, itens, plataformas) e `ui/` |
| `fases/` | seletor (`0/`) e as 5 fases (`1/` a `5/`) |
| `scripts/` | todo o código, separado por assunto |
| `assets/` | imagens, tileset, música e sons |
| `docs/` | GDD em PDF |
| `tools/` | gerador de sons (não faz parte do jogo) |

## Efeitos sonoros
Todos os efeitos sonoros foram **criados pela equipe** por síntese 8 bits (sem licença de terceiros):
`tools/gerar_sons.py` gera os arquivos `.wav` em `assets/sons/` (rodar com `python tools/gerar_sons.py`).

O autoload **Sons** (`scripts/sons.gd`) toca os efeitos:
- `Sons.tocar("nome")`: toca sempre (funciona também com o jogo pausado).
- `Sons.tocar_em("nome", global_position)`: só toca se o inimigo estiver perto da tela.
- Todo botão do jogo toca o som `clique` sozinho.
- Os efeitos usam o barramento de áudio **Efeitos**, separado da música.

| Som | Quando toca |
|-----|-------------|
| pulo, dano, morte, pisao | jogador pula, se machuca, perde todas as vidas, pisa num inimigo |
| inimigo_derrotado, mergulho | inimigo morre, águia/morcego mergulha |
| chefe_investida, chefe_derrotado | chefe avança, chefe derrotado |
| cereja, gema, chave, checkpoint | coletáveis e bandeira |
| porta_trancada, porta_abre, entrar_porta | porta da saída |
| plataforma_treme | plataforma que cai |
| clique, pausa, game_over, fase_concluida | interface |
