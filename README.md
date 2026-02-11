# so_long
Um jogo 2D de exploração desenvolvido em C utilizando a biblioteca gráfica **MiniLibX**. O projeto foca em renderização de sprites, gerenciamento de janelas e lógica de validação de mapas.

## 🎮 O Jogo

O objetivo é simples: controle o esquilo, colete todas as nozes (C) e chegue à árvore (E).

* **Controles:** `W`, `A`, `S`, `D` para mover e `ESC` para fechar o jogo.

![so_long](assets/sprites/so_long.png)

## 🚀 Como Executar

```bash
make
assets/maps/map2.ber

```

## 🛠️ Aspectos Técnicos

* **Gráficos**: Manipulação de imagens `.xpm` e renderização via buffer.
* **Eventos**: Hooking de teclado e fecho de janela (X da janela) para encerramento limpo.
* **Memória**: Gerenciamento rigoroso de memória para evitar leaks tanto na stack/heap quanto nos ponteiros da MLX.
* **Algoritmo**: Verificação de caminhos válidos antes do início da partida.