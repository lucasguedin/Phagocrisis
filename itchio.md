Aqui está o texto readequado e pronto para colar direto na página do **Itch.io**, mantendo as informações originais (inclusive o link do outro jogo do Marcão e os itens do protótipo), mas removendo os trechos copiados do enunciado do professor e organizando tudo no padrão exigido (**Descrição geral**, **Como jogar / Objetivos e Controles**, **O que está implementado** e **Créditos**):

---

# PhagoCrisis

**PhagoCrisis** é um jogo 2D *top-down* no estilo *Twin-Stick Shooter / Roguelite* desenvolvido na **Godot Engine 4** para a disciplina **OPT010 — Desenvolvimento de Jogos** (UTFPR — Câmpus Campo Mourão).

Você controla um **fagócito** (célula de defesa do organismo) que precisa avançar por tecidos infectados, destruir os ninhos que geram novos patógenos, evoluir seus atributos e eliminar os chefes de cada nível — começando pela **Infecção Viral** (Nível 1, contra o **Bacteriófago**) e avançando para a mutação celular do **Nível 2** (contra a **Mãe Sentinela Neoplásica**).

---

## Como Jogar

### Objetivo
* Em cada sala, **destrua todos os spawners (ninhos)** e **elimine todos os inimigos** para destravar a porta no topo da arena e avançar para a próxima sala.
* Fique atento aos **orbes** dropados pelos inimigos e portais (eles recuperam vida e energia/ATP) e ao **Baú do Tesouro**, que aumenta sua vida máxima, restaura seu HP/ATP e dobra o dano dos seus tiros.
* Ao vencer um nível, ele fica desbloqueado na tela de **Níveis** do menu principal para você jogar novamente quando quiser, sem precisar recomeçar do zero.

### Controles
O jogo possui suporte completo a **Teclado + Mouse**, **Controle (Gamepad)** e **Touch (Mobile)**:

| Ação | Teclado e Mouse | Controle (Gamepad) | Mobile (Touch) |
| :--- | :--- | :--- | :--- |
| **Movimentar** | `W`, `A`, `S`, `D` ou Setas | Analógico Esquerdo ou D-Pad | Arrastar na metade esquerda da tela |
| **Mirar (360°)** | Cursor do Mouse | Analógico Direito | Arrastar na metade direita da tela |
| **Atirar (rajada de 3 tiros)** | Botão Esquerdo do Mouse ou `Espaço` | `RT / R2` ou `RB / R1` | Tocar/arrastar na metade direita |
| **Dash (Esquiva)** | `E`, `Shift` ou Botão Direito do Mouse | `LT / L2`, `LB / L1`, `A / Cruz` ou `X / Quadrado` | Botão `DASH` na tela |
| **Pausar** | `P` ou `Esc` | `Start / Options` | Botão `II PAUSA` na tela |
| **Reiniciar Nível** | `R` | `A / Cruz` (na tela de fim de jogo) | Botão `JOGAR NOVAMENTE` |

---

## O que esta versão jogável inclui

Esta entrega corresponde ao protótipo jogável do projeto e responde na prática *"Como o jogo é jogado?"*, contando com:
* **2 níveis completos (10 salas interligadas):** Nível 1 (Infecção Viral + Boss Bacteriófago) e Nível 2 (Células Cancerosas + Boss Mãe Sentinela Neoplásica).
* **Inimigos e obstáculos completos:** Inimigos corpo a corpo (com perseguição e desvio de paredes), inimigos atiradores, chefes com padrões de ataque próprios e spawners destrutíveis específicos para cada tipo.
* **Itens e modificadores:** Baú de upgrade (mais vida máxima + dobro de dano) e drops de recuperação de vida/ATP.
* **Mecânicas de interação do jogador:** Mira contínua 360°, rajada de 3 disparos em linha reta, dash com consumo/regeneração de ATP e invencibilidade temporária.
* **Controles multiplataforma:** Teclado/Mouse, Controle de Console (inclusive navegação nos menus) e suporte Touch/responsivo para tela cheia ou mobile.
* **Menu principal, Pausa, Opções de volume e Seleção de Níveis** com salvamento de progresso.

---

## Créditos

Projeto desenvolvido na **UTFPR — Câmpus Campo Mourão** (OPT010 — Desenvolvimento de Jogos, Prof. Marcos Silvano Almeida):

* **Victor Angelo Souza Santos** — Programador A (Jogador, mecânicas de combate/dash, controles duais, HUD, menus, seleção de níveis e builds)
* **Lucas Silva Guedin** — Programador B (Estrutura do mundo, IA de inimigos/chefes, spawners, menus/áudio e publicação)
* **Lucas Antonio Marcão** — Artista Técnico (Arte gráfica autoral em Pixel Art e Level Design das salas)

> **Projeto extra do Marcão:** quer testar outro joguinho de labirinto massa feito pelo Marcão? Acesse: https://lab-game-marcao.netlify.app/

---

*Dica para a página do Itch.io:* suba também 2 ou 3 prints do jogo (Menu Principal, combate no Nível 1 e combate no Nível 2) e marque **Fullscreen button** e **SharedArrayBuffer support** em *Embed Options* na hora de publicar o ZIP Web.