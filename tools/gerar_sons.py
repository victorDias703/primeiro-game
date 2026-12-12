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
