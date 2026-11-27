# HAWKINS — Mapa pós-Mundo Invertido (Roblox / Studio Lite)

> **Regras obrigatórias de desenvolvimento:** ver [`REGRAS.md`](REGRAS.md) (valem para todas as etapas).
## Documento de Pesquisa e Planejamento Técnico — Etapa 1

> **Status:** planejamento. Nenhum mapa foi construído e nenhum script de construção foi escrito.
> **Nada neste documento foi testado no Roblox Studio Lite.** Valores numéricos de iluminação, orçamento
> de Parts e tempos de geração são **estimativas de projeto** e serão confirmados ou corrigidos na Etapa 0
> (diagnóstico) e nas inspeções de cada etapa.

### Legenda de confiabilidade

| Marca | Significado |
|---|---|
| **[SÉRIE]** | Elemento presente na série, com alta confiança. |
| **[SÉRIE?]** | Elemento que acredito estar na série, mas cujos detalhes (posição, aparência exata) devem ser conferidos nos episódios antes de modelar. |
| **[IMPRENSA]** | Informação vinda de sinopses/cobertura de imprensa, não conferida em cena. |
| **[ADAPTAÇÃO]** | Decisão criativa para o jogo. Não é fato da série. |

---

## 1. Resumo do conceito visual

**Hawkins, Indiana, algumas semanas/meses depois que os quatro portais de Vecna se abriram.**
A cidade ainda é reconhecível — ruas de subúrbio americano dos anos 80, centro de tijolos de dois andares,
floresta densa ao redor — mas foi rasgada por **quatro grandes fendas avermelhadas** que partem dos locais
das mortes de Vecna e **convergem para uma cratera perto do centro**. Ao longo das fendas, o Mundo
Invertido "vaza": solo escurecido, cipós/tentáculos orgânicos subindo pelas paredes, árvores mortas,
partículas flutuando no ar e céu carregado com relâmpagos vermelhos.

Três camadas de leitura visual:

1. **Hawkins preservada** (bordas do mapa, parte oeste do centro, Loch Nora): cores dessaturadas de
   outono, céu nublado, aparência "normal", mas abandonada (carros parados, cartazes, barricadas).
2. **Zona de transição** (60–200 studs das fendas): grama acinzentada, árvores sem folhas, primeiros cipós,
   danos estruturais (rachaduras, postes inclinados, telhados afundados).
3. **Zona de ruptura** (0–60 studs das fendas e cratera): solo escuro/lamacento, asfalto levantado em placas,
   casas partidas ao meio, tentáculos grossos, brilho vermelho vindo das profundezas, esporos no ar.

Tom: cinematográfico, frio e sombrio, com **contraste de cor intencional** — paleta geral fria
(azul-acinzentada) e o **vermelho** reservado quase exclusivamente para o Mundo Invertido (fendas,
relâmpagos, portais). Isso dá ao jogador uma leitura imediata de "perigo".

**Momento escolhido [ADAPTAÇÃO]:** o final da 4ª temporada se passa em **março de 1986** [SÉRIE] e a 5ª
temporada em **outono de 1987** [IMPRENSA — sinopse oficial]. O mapa representa um "estado intermediário"
inventado: fendas ainda **abertas e ativas** (mais dramático que a versão militarizada da 5ª temporada),
com elementos opcionais de ocupação militar. Vegetação de fim de outono (árvores majoritariamente sem
folhas) — coerente com o período e **muito mais barata em Parts**.

---

## 2. Pesquisa e referências da série

### 2.1 Linha do tempo relevante
| Temporada | Época na série | Relevância para o mapa |
|---|---|---|
| T1 | Novembro de 1983 [SÉRIE] | Byers, Mirkwood, Laboratório, Benny's, pedreira, trilhos de trem |
| T2 | Outubro/Novembro de 1984 [SÉRIE] | Laboratório com túneis, Palace Arcade, cabana de Hopper |
| T3 | Verão de 1985 (4 de julho) [SÉRIE] | Starcourt Mall, piscina comunitária, hospital, Hawkins Post, siderúrgica |
| T4 | Março de 1986 [SÉRIE] | Creel House, Forest Hills, Lover's Lake, Hawkins High, Family Video, as fendas |
| T5 | Outono de 1987 [IMPRENSA] | Quarentena militar de Hawkins |

### 2.2 O que acontece com Hawkins no fim da 4ª temporada
- Vecna precisava de **quatro mortes / quatro portais** para romper a barreira entre os mundos
  (o relógio que badala quatro vezes) [SÉRIE].
- Locais dos portais: **trailer de Eddie** (morte de Chrissy), **a estrada onde Fred é morto**,
  **Lover's Lake** (Patrick) e a **Creel House** (Max) [SÉRIE; os três primeiros confirmados por
  cobertura de imprensa, a Creel House pela cena final do ataque a Max].
- No final, **fendas incandescentes** rasgam a cidade; a cobertura descreve as rachaduras se
  espalhando e **convergindo para o centro da cidade** [IMPRENSA — posição exata da convergência
  deve ser conferida em cena].
- A população trata o evento como **terremoto**; há moradores indo embora, centro de ajuda/abrigo
  (acredito que no ginásio da Hawkins High) [SÉRIE?].
- Cena final: cores sendo drenadas, flores morrendo, partículas do Mundo Invertido caindo sobre a cidade
  [SÉRIE].

### 2.3 O que se sabe da 5ª temporada (somente o mínimo, a confirmar)
- Outono de 1987; Hawkins sob **quarentena militar**; caça a Eleven [IMPRENSA — sinopse].
- Cobertura menciona que as fendas foram **cobertas com placas de metal** e que há uma **base militar** em
  torno do portal central e postos de controle [IMPRENSA — não conferido].
- **Uso no mapa:** cercas, barreiras, sacos de areia, holofotes, tendas e postos de controle como
  **camada obrigatória** (definido pelo usuário na revisão 2), modelada como [ADAPTAÇÃO]: não vou chamar a base
  militar de "fiel" sem referência visual.

### 2.4 Como o Mundo Invertido afeta o ambiente [SÉRIE]
| Elemento | Na série | Tradução para o jogo |
|---|---|---|
| Atmosfera | Escura, fria, azul-acinzentada, neblina | `Atmosphere` densa + `ColorCorrection` fria |
| Partículas | Partículas/esporos/cinzas flutuando o tempo todo | `ParticleEmitter` lento, poucos emissores grandes |
| Céu | Nuvens pesadas com **relâmpagos vermelhos** (T4) | `Clouds` escuras + flash periódico no `Lighting` |
| Vegetação | Cipós/vinhas escuros e orgânicos cobrindo tudo; tentáculos ligados à mente coletiva | Cadeias de cilindros afunilados, cor carne/marrom-escuro |
| Portais | Membranas orgânicas avermelhadas/alaranjadas | Material `Neon` vermelho no fundo das fendas, sem textura |
| Tempo congelado | O Mundo Invertido está "parado" em 6 nov. 1983 (T4) | Não se aplica à cidade-superfície; detalhe narrativo opcional |
| Fendas (T4) | Rachaduras com brilho vermelho/fogo | Escavação no Terrain + bordas de rocha + brilho Neon |

### 2.5 Locais de Hawkins que podem ser representados
| Local | Fonte | Prioridade no mapa |
|---|---|---|
| Centro de Hawkins (rua principal, prédios de tijolos de 2 andares) | [SÉRIE]; filmado em Jackson, Geórgia [SÉRIE? — locação de filmagem] | A |
| Melvald's General Store (onde Joyce trabalha) | [SÉRIE] | A |
| Delegacia de Hawkins | [SÉRIE] | A |
| Palace Arcade | [SÉRIE] T2 | B |
| Family Video | [SÉRIE] T4 | B |
| Biblioteca Pública de Hawkins | [SÉRIE?] | B |
| Benny's Burgers (beira da floresta) | [SÉRIE] T1 | B |
| Bradley's Big Buy (supermercado) | [SÉRIE] T1 | C |
| Hawkins Memorial Hospital | [SÉRIE] T3/T4 | B |
| The Hawkins Post (jornal) | [SÉRIE] T3 | C |
| Hawkins High School (+ ginásio, campo) | [SÉRIE] T4 | A (ponto de spawn) |
| Hawkins Middle School | [SÉRIE] T1–T3 | B |
| Hawkins National Laboratory (cercas, guarita) | [SÉRIE] T1–T2 | A |
| Starcourt Mall (ruínas, queimado na T3, abandonado na T4) | [SÉRIE] | A (parcial) |
| Forest Hills Trailer Park (trailers de Eddie e Max) | [SÉRIE] T4 | A — origem da fenda 1 |
| Creel House (casa vitoriana, relógio de pêndulo) | [SÉRIE] T4 | A — origem da fenda 3 |
| Lover's Lake (+ casa de barcos) | [SÉRIE] T4 | A — origem da fenda 4 |
| Estrada da morte de Fred | [SÉRIE] (local exato não confirmado) | A — origem da fenda 2 |
| Casa dos Byers (madeira, isolada no mato; parede do alfabeto com luzes de Natal) | [SÉRIE] T1 | A |
| Mirkwood (área de floresta onde Will some) | [SÉRIE] T1 | A |
| Castle Byers (forte de Will) | [SÉRIE] | C |
| Loch Nora (bairro rico, casa de Steve) | [SÉRIE] | B |
| Bairro dos Wheeler (subúrbio de classe média) | [SÉRIE]; layout de rua [ADAPTAÇÃO] | A |
| Pedreira Sattler | [SÉRIE] T1 | C |
| Trilhos de trem | [SÉRIE] T1 | B |
| Cabana de Hopper (floresta) | [SÉRIE] T2–T3 | C |
| Piscina comunitária | [SÉRIE] T3 | C |
| Siderúrgica Brimborn | [SÉRIE] T3 | C (fora do escopo inicial) |
| Cemitério | Existe na série [SÉRIE?]; aparência [ADAPTAÇÃO] | B |

**Importante:** a série **não apresenta um mapa oficial completo e consistente** da cidade. A geografia
abaixo (posição relativa de bairros, distâncias, traçado das ruas) é **totalmente [ADAPTAÇÃO]**, apenas
inspirada no que se vê em cena (ex.: Byers e Laboratório cercados por floresta, Loch Nora como bairro nobre,
trailer park na periferia).

### 2.6 Estética anos 1980 (Midwest americano)
- **Casas:** térreas ou de 2 andares, revestimento de tábuas horizontais (clapboard), telhado de duas
  águas com telhas asfálticas, varanda frontal, garagem anexa, chaminé de tijolo, janelas guilhotina com
  venezianas, gramado na frente, cerca de madeira (picket) ou alambrado.
- **Centro:** fachadas de tijolo de 2–3 andares, vitrines com toldos, letreiros pintados/neon, calçadas
  largas, postes com luz alaranjada (vapor de sódio), semáforos suspensos por cabo sobre cruzamentos.
- **Infraestrutura:** postes de madeira com travessas e fios, hidrantes, caixas de correio, telefones
  públicos, bancos, lixeiras metálicas, placas de PARE octogonais, faixas amarelas duplas.
- **Veículos (genéricos, sem marcas):** sedãs quadrados, station wagons com painel de madeira, picapes,
  vans; **bicicletas BMX** (icônicas da série [SÉRIE]).
- **Props narrativos [SÉRIE]:** luzes de Natal e alfabeto na parede (Byers), relógio de pêndulo (Creel),
  walkie-talkies, cartazes de "desaparecido" [SÉRIE?].

> **Aviso de propriedade intelectual:** "Stranger Things", seus nomes, logotipos e músicas pertencem à
> Netflix. Um mapa de fã pode ser removido do Roblox por denúncia de direitos autorais. Recomendo **não usar
> logotipos, fontes oficiais, músicas ou áudio da série** e decidir (ver §12) se os letreiros usarão os nomes
> reais ou variantes.

---

## 3. Planejamento das regiões do mapa [ADAPTAÇÃO]

### 3.1 Sistema de coordenadas
- Origem (0, 0, 0) no centro do mapa. **X** = oeste→leste. **Z** = norte→sul (−Z é norte).
- **Área jogável:** 2048 × 2048 studs (X e Z de −1024 a +1024).
- **Anel de floresta/colinas de borda:** até ±1280 (terreno simplificado, visível mas inacessível).
- Grade de planejamento: **células de 8 studs** (256 × 256 células na área jogável).

### 3.2 Mapa esquemático (cada caractere ≈ 64 studs)

```
        -1024                     0                      +1024   (X →)
 -1024  ^^^^^^^^^^^^^^FFFFFFFFFFFFFFFFFFFFFFFFFFFFF^^^^^^^^^^^^^
        ^QQQ FFFFFFFFFFFFFFFFF[LAB LAB]FFFFFFFFFFFFFFFFFFFF ^^^^
        ^QQQ FFFFFFFFFFFFFFFFF[LAB LAB]FFFFFFFFFF NNNNNNNNNN ^^^
        FFFFF RRRRRRRRRRR FFFFFFF|FFFFFFFFFFFF NNNNNNNNNNN FFFF
        FFFF  RRRRRRRRRRR        |             NNNNNNNNNNN FFFF
        FF    RRRRRRRRRRR        |    [HIGH SCHOOL] NNNNNN FFFF
        FF CC RRRRRRRRRRR        |    [  + campo  ]        FFFF
  Z     ##CC   [MIDDLE]          |                         FFFF
  ↓     ##\\\\\ cemitério        |                     ~~~~~ FF
     0  ===========\\\\\=[DELEG]=CENTRO=====(((O)))//////~~LAGO~~
        FF         \\\  [CENTRO][CENTRO]  (cratera)    ~~~~~ FF
        FF  -  -  -  - \\\-  -  -  -  -//  -  -  -  -  - FFFF   (trilhos)
        FFF  [HOSP]      \\\      ||  //                   FFFF
        TTTT            \\\\      || //                 SSSS FF
        TTTT TT       ////        ||/                   SSSS FF
        TTTTTT ///////           |||        [STARCOURT] SSSS FF
        FFFFFFFFFFFF   FFFFFFFFF ||| F2  FFFFFFFFFFFFFFFFFFFFFF
        FFF [BYERS] FFF MIRKWOOD FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
 +1024  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
```
Legenda: `^` cristas de borda · `F` floresta · `R` bairro residencial (estilo Wheeler) · `N` Loch Nora ·
`T` Forest Hills Trailer Park · `S` estacionamento/ruínas Starcourt · `Q` pedreira · `C` Creel House (colina) ·
`~` Lover's Lake · `=` Rua Principal (eixo L-O) · `|` Avenida N-S · `-` trilhos · `\ / (O)` fendas e cratera ·
`#` estrada rural oeste.
> O ASCII é aproximado; as coordenadas oficiais do projeto são as da tabela 3.3.

### 3.3 Regiões (coordenadas aproximadas, em studs)

| # | Região | Centro (X, Z) | Extensão aprox. | Altura base (Y) | Estado |
|---|---|---|---|---|---|
| R1 | **Centro de Hawkins** | (0, 0) | 520 × 360 | 40 | Metade oeste preservada / metade leste destruída pela cratera |
| R2 | Bairro residencial "Wheeler" | (−430, −560) | 560 × 480 | 48–62 (encosta suave) | Majoritariamente preservado; borda sul em transição |
| R3 | Loch Nora | (560, −640) | 480 × 400 | 70–95 (colina NE) | Preservado (contraste "rico x destruído") |
| R4 | Hawkins High School | (400, −260) | 320 × 220 | 45 | Preservado; abrigo/relief center; **spawn** |
| R5 | Hawkins Middle School + cemitério | (−400, −170) e (−480, 60) | 220 × 160 cada | 38–44 | Transição (fenda 3 passa ao sul) |
| R6 | Creel House | (−860, −120) | 160 × 160 | 95 (topo de colina) | **Origem da Fenda 3**; muito contaminada |
| R7 | Forest Hills Trailer Park | (−760, 520) | 340 × 260 | 30 | **Origem da Fenda 1**; muito destruída |
| R8 | Lover's Lake + casa de barcos | (760, 40) | 360 × 240 (lago) | água em 18; margens 22–30 | **Origem da Fenda 4** |
| R9 | Hawkins National Laboratory | (0, −880) | 360 × 240 (com cerca) | 75 (platô na floresta) | Abandonado, preservado, cercado |
| R10 | Ruínas do Starcourt Mall | (700, 620) | 340 × 260 (inclui estacionamento) | 32 | Queimado/abandonado + transição |
| R11 | Mirkwood + Casa dos Byers + Castle Byers | (−420, 860) | 500 × 300 | 25–40 | Floresta escura, preservada (exceto borda leste) |
| R12 | "Estrada de Fred" (origem 2) | (240, 860) | estrada rural na floresta sul | 30 | **Origem da Fenda 2** |
| R13 | Hospital | (−300, 360) | 200 × 140 | 34 | Transição (Fenda 1 passa perto) |
| R14 | Pedreira Sattler | (−900, −820) | 220 × 220 | cava até −20 | Natural, preservada (opcional) |
| R15 | Cratera Central / Zona militar | (160, 40) | Ø 180 (cratera) + 120 de perímetro | fundo em −160 | Epicentro |
| R16 | Floresta periférica | anel externo | — | 40–140 | Preenchimento visual + trilhas |

### 3.4 Ruas, cruzamentos e caminhos

**Eixos principais (pavimentados):**
| Via | Traçado | Largura total | Observações |
|---|---|---|---|
| Rua Principal (L-O) | De (−1024, 0) a (1024, 40); reta no centro, curvas suaves nas extremidades | 40 (2 faixas + estacionamento) + calçadas 10 | Cortada pela cratera/fenda 4 a leste do centro |
| Avenida N-S | De (0, −860) (portão do Laboratório) a (60, 1024) | 28 + calçadas 8 | Vira estrada rural de floresta ao norte do bairro e ao sul dos trilhos |
| Estrada Loch Nora | Do centro (120, −80) subindo em curvas até (560, −640) | 24 | Acompanha a encosta; inclinação máx. ~12% |
| Estrada do Lago | Ramal da Rua Principal até (650, 120) | 20 | Termina no estacionamento de cascalho da margem |
| Estrada do Starcourt | Da Rua Principal (420, 30) até (700, 500) | 28 | Leva ao estacionamento enorme |
| Estrada da Creel House | Da Rua Principal (−620, 0) subindo até (−860, −120) | 16, sem calçada | Rural, asfalto rachado |
| Estrada de Mirkwood | Da Avenida N-S (40, 400) até (−420, 860) | 20, sem calçada | Rural, floresta dos dois lados |
| Estrada do trailer park | Da Rua Principal (−500, 0) até (−760, 520) | 20 | Passa junto ao hospital |

**Secundárias:** grade irregular no bairro Wheeler (ruas de 24 com calçada de 8; quarteirões de
~200 × 140; **2 cul-de-sacs**), ruas curvas em Loch Nora (lotes maiores), vielas atrás das lojas do centro (12),
acesso às escolas, anel interno do trailer park (14, sem calçada, cascalho).

**Caminhos de terra / trilhas (8–10 studs, material `Ground`/`Mud`):** Byers ↔ Castle Byers ↔ Mirkwood,
Laboratório ↔ bairro Wheeler (atalho pela floresta), Creel House ↔ cemitério, margem do lago, trilha ao longo
dos trilhos.

**Trilhos de trem:** linha L-O em Z ≈ +250, com **passagem de nível** na Avenida N-S (cancela e sinal).

**Cruzamentos-chave:**
1. Rua Principal × Avenida N-S (centro, semáforo suspenso).
2. Rua Principal × Estrada Loch Nora (próx. Hawkins High).
3. Avenida N-S × trilhos (passagem de nível).
4. Rua Principal × Estrada do Starcourt (destruído pela fenda 4 → ponte improvisada).

### 3.5 Distribuição de edificações (alvo)
| Região | Quantidade alvo |
|---|---|
| Centro | 16–20 prédios comerciais (fachadas), 1 delegacia, 1 praça |
| Bairro Wheeler | 28–34 casas |
| Loch Nora | 10–12 casas grandes |
| Trailer park | 18–22 trailers |
| Escolas | 2 complexos (prédios principais + ginásio + campo) |
| Laboratório | 1 prédio principal + guarita + 2 anexos + cerca |
| Starcourt | Fachada parcial + 1 ala desabada + estacionamento |
| Isolados | Creel House, casa dos Byers, Benny's, casa de barcos, hospital, posto de gasolina |

### 3.6 Fendas dimensionais [ADAPTAÇÃO baseada em SÉRIE]
Quatro fendas principais, cada uma definida por uma **polilinha de 6–9 pontos de controle** com
deslocamento aleatório determinístico (ruído) para bordas irregulares, convergindo na cratera R15.

| Fenda | Origem | Rota | Comprimento aprox. | Largura (origem → cratera) | Profundidade |
|---|---|---|---|---|---|
| F1 | Trailer park (−760, 520) | NE: atravessa trilhos, passa a leste do hospital, entra no centro pelo sul | ~1050 | 10 → 50 | 40 → 140 |
| F2 | Estrada de Fred (240, 860) | N: corre paralela à Avenida N-S, corta trilhos, entra pela praça sul | ~850 | 10 → 45 | 40 → 130 |
| F3 | Creel House (−860, −120) | L: desce a colina, passa entre cemitério e Middle School, corta a Rua Principal a oeste do centro | ~1030 | 12 → 50 | 50 → 140 |
| F4 | Lover's Lake (760, 40) | O: sai da margem oeste do lago, corta a Rua Principal e a Estrada do Starcourt | ~620 | 15 → 55 | 50 → 150 |
| Cratera | (160, 40) | — | Ø 180 | — | fundo em Y ≈ −160 |

- A F4 começa **na margem** do lago (não dentro da água) para evitar problemas de água escorrendo/terrain
  de água em contato com a escavação. [ADAPTAÇÃO técnica]
- As fendas **alargam e aprofundam** em direção à cratera (sensação de "força convergente").
- Ramificações secundárias: 2–3 rachaduras finas (2–6 studs, profundidade 8–20) saindo de cada fenda,
  só decorativas.

**Conectividade obrigatória (evita regiões isoladas):**
| Fenda | Travessia 1 | Travessia 2 | Travessia 3 |
|---|---|---|---|
| F1 | Ponte militar metálica na Estrada do trailer park | Árvore caída perto dos trilhos | Ponto estreito (≤ 6 studs) pulável |
| F2 | Ponte improvisada na Estrada de Mirkwood | Trecho de trilho de trem suspenso (vigas) | — |
| F3 | Estrada da Creel House intacta (fenda passa por baixo como túnel estreito) | Ponte de tábuas no cemitério | — |
| F4 | Ponte militar na Rua Principal | Ponte na Estrada do Starcourt | Margem norte do lago (contorno) |

> Pulo padrão do Roblox (JumpPower 50, gravidade 196,2): tempo de voo ≈ 0,51 s → alcance horizontal
> ≈ 8 studs a 16 studs/s. Logo, **vãos puláveis ≤ 6 studs**; acima disso é preciso ponte.

---

## 4. Proposta de escala e dimensões

**Referência:** personagem R15 padrão ≈ 5 studs de altura (R6 = 5 studs). Adoto **"escala de jogo"
≈ 1 stud = 0,30–0,33 m**, ampliando portas e pés-direitos ~15% em relação ao real para a câmera em
terceira pessoa não atravessar paredes. [ADAPTAÇÃO]

| Elemento | Dimensão (studs) | Equivalente aprox. |
|---|---|---|
| Porta residencial | 4 × 7,5 | 1,2 × 2,4 m |
| Pé-direito casa | 11–12 | 3,5 m (piso a piso) |
| Pé-direito comercial (térreo) | 14 | 4,5 m |
| Janela residencial | 3,5 × 5 | 1,1 × 1,6 m |
| Casa (planta) | 28–36 × 36–48 | 10 × 13 m |
| Lote residencial | 56–64 × 90 | — |
| Recuo frontal | 18–24 | — |
| Rua residencial (2 faixas) | 24 + calçadas 8 | — |
| Rua Principal | 40 + calçadas 10 | — |
| Meio-fio | 0,6 de altura | — |
| Carro sedã | 15–16 × 6,4 × 4,6 | 4,8 m de comprimento |
| Station wagon / picape | 17 × 6,6 × 5,2 | — |
| Poste de madeira | 30 de altura | — |
| Poste de iluminação | 22 | — |
| Árvore decídua | 30–55 | — |
| Pinheiro de floresta | 55–90 | — |
| Prédio do centro (2–3 andares) | 24–40 largura × 30–60 prof. × 28–42 altura | — |
| Hawkins High | ~240 × 160, 2 andares (30) | — |
| Laboratório | ~200 × 120, 3–4 andares (40–52) | — |
| Trailer | 14 × 56 × 12 | — |

**Densidade e tempo de travessia:** velocidade padrão 16 studs/s → atravessar o mapa (2048) ≈ 2 min;
diagonal ≈ 3 min. Suficiente para exploração sem trajetos cansativos. Se o jogo tiver corrida/sprint,
o mapa continua adequado.

**Grade de alinhamento:** todas as dimensões de construção em múltiplos de **0,2 stud** e posições
arredondadas para **0,05 stud** → elimina frestas e sobreposições por erro de ponto flutuante.

---

## 5. Planejamento do relevo

### 5.1 Princípios
- Indiana é relativamente plana; as locações de filmagem na Geórgia têm colinas suaves e muita mata.
  Escolha: **colinas suaves e onduladas no centro**, relevo mais acidentado na periferia. [ADAPTAÇÃO]
- O relevo é gerado por uma **função de altura determinística** `altura(x, z)` composta por camadas:

| Camada | Função | Amplitude |
|---|---|---|
| Base ondulada | `math.noise` fBm, 3 oitavas, comprimento de onda 600/250/90 | ±14 studs |
| Formas desenhadas | "Influências" radiais com transição *smoothstep*: platôs (centro, laboratório), colinas (Creel, Loch Nora), bacia (lago), cava (pedreira) | definida por região |
| Cristas de borda | Rampa crescente a partir de r > 900 até a borda (+60 a +140) | — |
| Corredores de rua | Achatamento lateral: a seção transversal da rua fica plana; ao longo dela, altura suavizada (média móvel) | — |
| Fendas | **Não** entram na função de altura: são escavadas depois com `Air` | — |

### 5.2 Perfil de alturas (Y)
| Área | Y |
|---|---|
| Fundo do lago | 4 (água até 18) |
| Trailer park, Starcourt (baixadas) | 28–32 |
| Centro (platô suave) | 38–42 |
| Escolas | 40–46 |
| Bairro Wheeler (encosta) | 48–62 |
| Laboratório (platô) | 72–78 |
| Loch Nora (colina) | 70–95 |
| Creel House (topo) | 95–100 |
| Cristas de borda | 100–180 |
| Fundo das fendas | −40 a −140 |
| Fundo da cratera | −160 |

### 5.3 Regras de suavidade
- **Inclinação máxima** em áreas caminháveis: 30°; em ruas: ~7° (12%); áreas de construção: platô local
  com tolerância de ±1,5 studs (compensado pela fundação).
- Transições entre formas desenhadas e o ruído base: *smoothstep* em faixa de 80–150 studs — nunca
  degraus abruptos.
- As ruas são planejadas **antes** de escrever o terreno: o corredor da rua altera o campo de alturas, então
  o asfalto acompanha o relevo de forma natural.

### 5.4 Fendas integradas ao terreno
1. Para cada ponto amostrado (a cada 6–8 studs) da polilinha da fenda: `FillBall(Air)` com raio variável
   (ruído) + `FillBlock(Air)` vertical para a profundidade → paredes irregulares.
2. **Lábios elevados** nas bordas: pequenas elevações (+1 a +3) com material `Rock`/`Ground`, simulando
   solo empurrado.
3. Paredes internas pintadas com `Basalt`/`Slate`/`Rock` em camadas (faixas de material por profundidade).
4. Fundo: material `CrackedLava` (brilho alaranjado nativo do material) + Parts `Neon` vermelhas
   espaçadas, não contínuas.
5. Zona de contaminação ao redor: substituição de material da superfície (Grass → Ground → Mud) por distância.

### 5.5 Água
- Lover's Lake com `Terrain` material `Water` (preenchido com `FillBlock`), nível Y = 18.
- Riacho opcional ligando o lago à floresta sul (estreito, raso). Opcional pelo custo.

---

## 6. Construções e elementos ambientais

### 6.1 Sistema modular de construção ("Kit")
Toda edificação é montada por funções reutilizáveis, não à mão:

| Função | Gera | Parts típicas |
|---|---|---|
| `parede(comprimento, altura, janelas, porta)` | Parede dividida em pilares + verga + peitoril ao redor das aberturas | 2N + 3 |
| `janela(largura, altura, acesa)` | Vidro escuro (opaco, refletância baixa) ou `Neon` amarelado (poucas acesas) + moldura | 2–3 |
| `telhadoDuasAguas(l, c, inclinação)` | 2 `WedgePart` + cumeeira | 3–4 |
| `telhadoQuatroAguas` | Wedges + CornerWedges | 6–8 |
| `varanda`, `chamine`, `garagem`, `degraus` | Elementos de fachada | 3–10 cada |
| `fundacao(pontosDoChao)` | Bloco de fundação que vai até abaixo do ponto mais baixo do terreno | 1 |
| `danificar(modelo, nivel)` | Aplica destruição (ver 6.4) | ± |

Orçamento por tipo: casa simples 45–70 Parts, casa grande 80–120, prédio de centro 60–110 (fachada
detalhada, fundos simples), trailer 15–25.

**Interiores:** somente **4–6 interiores** completos (sala dos Byers com parede do alfabeto e luzes;
sala da Creel House com relógio de pêndulo; ginásio da Hawkins High como abrigo; loja Family Video ou
Melvald's; recepção do Laboratório; delegacia). Os demais prédios têm janelas escuras e portas fechadas
(convenção comum em jogos e grande economia de Parts).

### 6.2 Variação para evitar repetição
- Paleta de revestimento por casa (8–10 cores dessaturadas de anos 80: verde-musgo, mostarda, marrom,
  azul-acinzentado, bege, branco sujo).
- 5–6 plantas-base × variações (espelhamento, garagem esquerda/direita, varanda sim/não, 1 ou 2 andares).
- Recuo e rotação levemente variados (±2°) dentro do lote.
- Gerador aleatório **com semente fixa** → mapa idêntico em toda execução (facilita correções).

### 6.3 Elementos ambientais
- **Mobiliário urbano:** postes de madeira com fios (fios como Parts finas sem colisão), postes de luz
  com `Neon` alaranjado + poucas `PointLight`, semáforos suspensos, placas de PARE, hidrantes, caixas de
  correio, telefones públicos, bancos, lixeiras, cercas (picket / alambrado).
- **Veículos:** 5 modelos genéricos de baixo custo (10–18 Parts cada), alguns abandonados com portas
  abertas, 2–3 caídos parcialmente em fendas, bicicletas BMX.
- **Camada militar (obrigatória desde a revisão 2) [ADAPTAÇÃO inspirada em IMPRENSA T5]:** barreiras de concreto, sacos de areia,
  cercas com arame, holofotes, tendas, caminhões genéricos, pontes metálicas sobre fendas.

### 6.4 Destruição fisicamente integrada
| Técnica | Onde | Detalhe |
|---|---|---|
| Placas de asfalto levantadas | Bordas das fendas que cortam ruas | Parts `Asphalt` inclinadas 5–25°, apoiadas no terreno (base enterrada 1 stud) |
| Casa cortada | Casas cujo lote é atravessado pela fenda | A parte sobre a fenda é removida; a metade restante inclina 3–8° em direção ao vão |
| Telhado afundado | Zona de ruptura | Wedges do telhado rotacionados para dentro |
| Parede faltando | Zona de ruptura/transição | Remove 1 parede, expõe interior simples (piso + 2–3 móveis) |
| Queimado | Starcourt, partes do centro | Cor carvão + material `Slate`/`CorrodedMetal` |
| Postes inclinados | Transição | Rotação 8–20°, fios caídos |
| Entulho | Ao redor de prédios danificados | **1 caixa de colisão invisível** + 6–10 fragmentos sem colisão |
| Rachaduras no asfalto | Ruas na transição | Parts finas escuras rentes ao chão (sem colisão) |

### 6.5 Vegetação
| Tipo | Construção | Parts | Uso |
|---|---|---|---|
| Árvore decídua sem folhas | Tronco + 3–4 galhos inclinados | 4–5 | Ruas, quintais, transição |
| Árvore decídua com folhagem de outono | Tronco + 2–3 copas elipsoides | 3–4 | Áreas preservadas |
| Pinheiro | Tronco + 3 camadas elipsoides | 4 | Floresta |
| Árvore morta/contaminada | Tronco escuro torto + galhos + cipós | 5–7 | Zona de ruptura |
| "Parede de floresta" (borda) | Blocos de copa grandes e simples | 1–2 | Anel externo, atrás da neblina |
| Arbustos | 1 elipsoide | 1 | Jardins |

- Grama/solo são **materiais do Terrain** (custo zero em Parts). Cores ajustadas com
  `Terrain:SetMaterialColor` — como a cor é **global por material**, cada zona usa um material diferente:
  preservada = `Grass` (verde-amarelado apagado), transição = `LeafyGrass` (acinzentado),
  ruptura = `Ground`/`Mud` (marrom-escuro avermelhado).
- **Cipós e tentáculos:** cadeias de 4–8 cilindros afunilados com curvatura suave, cor carne/marrom-escuro
  (≈ RGB 55,25,25 a 80,40,35), alguns subindo por paredes, os maiores saindo das fendas. Somente os
  tentáculos grossos colidem.

---

## 7. Identidade visual

### 7.1 Materiais por superfície
| Superfície | Material | Observação |
|---|---|---|
| Ruas | Terrain `Asphalt` | Acompanha o relevo sem emendas |
| Calçadas | Terrain `Pavement` ou Parts `Concrete` | Parts dão meio-fio nítido |
| Revestimento de casas | `WoodPlanks` / `Wood` | — |
| Prédios do centro | `Brick` | — |
| Telhados | `Slate` (ou `RoofShingles` se disponível) | Materiais de 2022 dependem de config — testar |
| Metal (cercas, carros) | `Metal`, `CorrodedMetal`, `DiamondPlate` | — |
| Vidros | `SmoothPlastic` escuro, refletância 0,1–0,2 | Evita transparência (custo de renderização) |
| Paredes da fenda | Terrain `Basalt`/`Slate`/`Rock` | — |
| Fundo da fenda | Terrain `CrackedLava` + Parts `Neon` | — |
| Cipós | `SmoothPlastic` ou `Slate` escuro | — |

### 7.2 Iluminação (valores iniciais — **a calibrar em teste**)
| Propriedade | Valor proposto |
|---|---|
| `Lighting.ClockTime` | 17,4 (fim de tarde nublado) |
| `Lighting.Brightness` | 1,6 |
| `Lighting.Ambient` | RGB(60, 62, 75) |
| `Lighting.OutdoorAmbient` | RGB(95, 90, 105) |
| `Lighting.EnvironmentDiffuseScale` / `SpecularScale` | 0,4 / 0,3 (se disponíveis) |
| `Atmosphere` | Density 0,38 · Offset 0,22 · Color (150,145,155) · Decay (95,60,70) · Glare 0 · Haze 2 |
| `ColorCorrectionEffect` | Saturation −0,35 · Contrast 0,08 · Brightness −0,02 · Tint (232,236,255) |
| `BloomEffect` | Intensity 0,7 · Size 24 · Threshold 1,6 (só `Neon` brilha) |
| `Clouds` (sob Terrain) | Cover 0,85 · Density 0,65 · Color (85,65,70) |
| Relâmpago vermelho | A cada 25–60 s: flash curto de `Ambient`/`OutdoorAmbient` para tons vermelhos (0,15 s) + Part `Neon` de raio no céu por 0,2 s |

### 7.3 Partículas e efeitos (com moderação)
- **Esporos:** `ParticleEmitter` em Parts invisíveis grandes ao longo das fendas (1 a cada ~150 studs de
  fenda). Rate 3–6, Lifetime 8–12 s, Speed 0,3–1, tamanho 0,15–0,35, `LightEmission` 0,3. Texturas
  **embutidas do motor** (`rbxasset://textures/particles/...`) → não dependem de upload.
- **Brasas/vapor** subindo da cratera: 2–3 emissores.
- Fogo pontual: 2–4 instâncias `Fire` no centro destruído (opcional).
- Limites: ver §9.

### 7.4 Variação entre regiões
| Região | Paleta dominante | Assinatura |
|---|---|---|
| Centro oeste | Tijolo apagado, luz de sódio | Fachadas íntegras, vitrines escuras |
| Centro leste / cratera | Preto, vermelho, fumaça | Prédios partidos, brilho vermelho |
| Bairro Wheeler | Cores pastel dessaturadas | Gramados acinzentados, cercas |
| Loch Nora | Brancos e verdes | Casas grandes, intactas, abandonadas |
| Trailer park | Metal corroído, lama | Muitos cipós, árvores mortas |
| Creel House | Madeira escura, vitoriano | Tentáculos densos, neblina mais forte |
| Lago | Água escura, azul frio | Casa de barcos, cais quebrado |
| Laboratório | Concreto, cercas, luz fria | Isolamento, holofotes desligados |
| Mirkwood/Byers | Floresta escura | Luzes de Natal na casa dos Byers |
| Starcourt | Carvão, vidro quebrado | Estacionamento enorme vazio |

---

## 8. Viabilidade técnica — Roblox Studio Lite

### 8.1 O que é o Studio Lite (fatos pesquisados)
O **Studio Lite** é uma **experiência dentro do Roblox** (place `10959918411`) que funciona como ferramenta
de criação — muito usada em dispositivos móveis. Ou seja: o **motor de renderização e física é o do próprio
Roblox**, mas a **interface, o salvamento e a forma de executar scripts** são da própria experiência.

Informações encontradas (fórum de desenvolvedores do Roblox — tópico "Studio Lite Tips and FAQ" — e página
da experiência; o tópico tem cerca de 2 anos, então **alguns limites podem ter mudado**):

| Fato | Impacto no projeto |
|---|---|
| Terrain **não é importado** ao trazer jogos/modelos; o terreno pode ser criado **por script com `Terrain:FillBlock`** | Terreno será **100% gerado por script** |
| Limite de salvamento subiu de **4 MB para 36 MB** e conta **tudo o que está no Explorer** no momento do save | O mapa **não deve ficar salvo como Parts** |
| Um usuário relatou **~11.000 Parts** perto do limite de save | Confirma a decisão acima |
| Scripts podem **gerar instâncias em tempo de execução**, contornando o limite de save | Arquitetura de **geração procedural na execução** |
| **Unions** são importadas como blocos simples; algumas **SurfaceAppearances** podem não funcionar | Nada de Unions/CSG; nada de SurfaceAppearance |
| A **Toolbox** é um subconjunto do Creator Marketplace | Não depender de modelos/meshes da Toolbox |
| DataStore do jogo publicado não é acessível; DataStore bloqueado em teste | Nenhuma persistência por DataStore |
| Usuário relatou que a **versão do Lua é um pouco mais antiga** e um padrão comum de loop deu erro | **Sintaxe conservadora** (ver 8.3) |
| Sem servidores privados; compartilhamento só para 13+ | Sem impacto no mapa |

### 8.2 O que NÃO foi possível confirmar (testar na Etapa 0)
| Recurso | Por que importa | Alternativa se faltar |
|---|---|---|
| `ModuleScript` + `require` | Compartilhar código (Kit, Config) | `_G.Hawkins` registrado por um Script |
| `_G` compartilhado entre Scripts | Compartilhar grade de alturas e ocupação | Valores em Instances (`Folder` + `*Value`) + **raycast** para alturas |
| Biblioteca `task` (`task.wait`, `task.spawn`) | Pausas sem travar | `wait()` |
| `Terrain:WriteVoxels` / `ReadVoxels` | Terreno 5–20× mais eficiente e suave | `FillBlock` coluna a coluna |
| `Terrain:FillBall`, `FillWedge`, `SetMaterialColor` | Fendas e cores | `FillBlock(Air)` em degraus; materiais diferentes |
| `workspace:Raycast` + `RaycastParams` | Assentar objetos no chão | `FindPartOnRayWithIgnoreList` (legado) ou consulta à grade de alturas |
| `Atmosphere`, `Clouds`, `ColorCorrection`, `Bloom`, `Sky` | Visual | `Lighting.FogEnd/FogColor` |
| `SpecialMesh` (Sphere/Cylinder) | Copas elipsoides baratas | Parts `Ball`/`Cylinder` |
| `Attributes` (`SetAttribute`) | Sinais entre scripts | `BoolValue`/`IntValue` |
| `ParticleEmitter`, `PointLight`, `Fire` | Efeitos | Neon + animação de transparência |
| `LocalScript` e onde ele roda | Efeitos só no cliente | Tudo no servidor |
| `ServerScriptService` disponível na UI | Onde colocar Scripts | Pasta `Workspace.Hawkins._Scripts` |
| Materiais 2022 (`RoofShingles`, `Plaster`...) | Visual | `Slate`, `Concrete` |
| `Workspace.StreamingEnabled` | Carregar só o entorno | Orçamento rígido de Parts (não é configurável por script) |
| `Lighting.Technology` (Future/ShadowMap) | Sombras/luzes | Não é alterável por script; aceitar o que o Studio Lite usa |
| IDs de som | Ambiente sonoro | Sem som ou apenas sons públicos do Roblox |
| Velocidade de execução dos scripts | Tempo de geração | Reduzir resolução do terreno |

> **Hipótese importante (não confirmada):** como o Roblox não permite `loadstring` no cliente, é possível que o
> Studio Lite execute scripts dos usuários por um **interpretador escrito em Luau** — isso explicaria a "versão
> mais antiga do Lua". Se for verdade, scripts podem rodar **muitas vezes mais devagar** que no Studio desktop.
> Por isso o projeto inteiro é desenhado para **poucas chamadas pesadas, pausas frequentes e resolução
> ajustável**, e a Etapa 0 mede isso com cronômetro (`os.clock`).

### 8.3 Regras de sintaxe conservadora (todas as etapas)
Até a Etapa 0 provar o contrário, os scripts usarão **apenas Lua 5.1 + APIs do Roblox**:
- ❌ `+=`, `-=`, `..=` → ✅ `x = x + 1`
- ❌ `continue` → ✅ corpo do loop dentro de `if condicao then ... end` (ou função auxiliar com `return`)
- ❌ strings com crase/interpolação `` `{x}` `` → ✅ `..` e `string.format`
- ❌ anotações de tipo (`: number`), `export type`
- ❌ expressão `if a then b else c` → ✅ `(a and b) or c` com cuidado, ou `if` normal
- ❌ iteração generalizada `for k, v in t do` → ✅ `pairs`/`ipairs`
- ❌ `//` (divisão inteira) → ✅ `math.floor(a / b)`
- ❌ `table.find`, `table.clear`, `string.split` (exclusivos de Luau) → funções próprias pequenas
- ✅ `local espera = (task and task.wait) or wait` como único ponto de pausa
- ✅ Todo acesso a API incerta envolvido em `pcall` com mensagem clara no Output

### 8.4 Decisões de arquitetura resultantes
1. **Geração procedural determinística na execução** (semente fixa). O arquivo salvo contém **apenas os
   scripts** (alguns KB), não o mapa. Elimina o limite de 36 MB e o problema de Terrain não importado.
2. **Fonte única de verdade:** layout (regiões, ruas, fendas) em tabelas de dados, não espalhado em código.
3. **Grade de ocupação** de 8 studs compartilhada: cada célula marca `rua`, `fenda`, `agua`, `predio`,
   `arvore`... Toda colocação consulta a grade → elimina árvores em ruas, casas em fendas, sobreposições.
4. **Assentamento por raycast** (com fallback na grade de alturas) → nada flutua nem atravessa o chão.
5. **Etapas idempotentes:** cada script limpa a própria pasta antes de construir → pode rodar de novo
   sem duplicar.
6. **Execução no servidor** (`Script`), para que todos os jogadores vejam o mesmo mapa. Só efeitos
   puramente visuais e opcionais ficam em `LocalScript`.
7. **Tela de espera:** jogadores aparecem numa plataforma temporária alta até a geração terminar e depois
   são movidos para o spawn na Hawkins High.

### 8.5 Estimativa do custo de geração do terreno
| Opção | Chamadas | Qualidade |
|---|---|---|
| `WriteVoxels` em blocos de 64×64 colunas | ~1.000 chamadas | Superfície suave (ocupação fracionária) — **preferida** |
| `FillBlock` por coluna de 8×8 studs (núcleo) + 16×16 (anel) | ~65.000 + ~10.000 | Boa; topo suavizado pela ocupação parcial |
| `FillBlock` por coluna de 16×16 em tudo | ~25.000 | Mais "facetada"; fallback para aparelhos lentos |

A escolha será feita com o benchmark da Etapa 0 (tempo de 1.000 chamadas `FillBlock`).

---

## 9. Otimização e estabilidade

### 9.1 Orçamento global (alvo para celulares medianos — **estimativa, não medido**)
| Recurso | Alvo | Teto |
|---|---|---|
| Parts totais | **≤ 18.000** | 25.000 |
| `PointLight`/`SpotLight` ativas | ≤ 40 (todas com `Shadows = false`) | 60 |
| `ParticleEmitter` | ≤ 24 (soma de Rate ≤ 120/s) | 32 |
| Parts transparentes (0 < T < 1) | ≤ 300 | 600 |
| `Fire`/`Smoke` | ≤ 6 | 10 |
| Scripts com loop contínuo | 1 (relâmpago) + 1 opcional no cliente | 2 |

### 9.2 Orçamento de Parts por região
| Grupo | Parts |
|---|---|
| Ruas (meio-fio, faixas, postes, semáforos, placas) | 2.200 |
| Centro | 2.400 |
| Bairro Wheeler | 2.300 |
| Loch Nora | 1.100 |
| Trailer park | 500 |
| Escolas | 900 |
| Laboratório | 600 |
| Starcourt | 500 |
| Creel House, Byers, lago, hospital, isolados | 1.100 |
| Fendas e cratera (placas, rochas, neon, pontes) | 1.600 |
| Vegetação (≈ 900 árvores + arbustos) | 3.800 |
| Cipós/tentáculos | 600 |
| Veículos e props | 900 |
| **Total** | **≈ 18.500** |

### 9.3 Propriedades físicas padrão
| Tipo de Part | Anchored | CanCollide | CanTouch | CanQuery | CastShadow |
|---|---|---|---|---|---|
| Estrutural (paredes, pisos, telhados) | true | true | false | true | true |
| Decoração pequena (< 2 studs), fios, faixas | true | false | false | false | false |
| Folhagem, cipós finos | true | false | false | false | false (exceto copas grandes) |
| Tentáculos grossos, entulho "caixa" | true | true | false | true | true |
| Zonas de morte nas fendas | true | false | **true** | false | false |
| Paredes invisíveis de limite | true | true | false | false | false |

- **Nenhuma Part desancorada** no mapa (sem física dinâmica → sem objetos caindo, rolando ou travando o servidor).
- Sem `Weld`s (tudo ancorado). Modelos com `PrimaryPart` para mover via `PivotTo`.
- Colisão simplificada: pilhas de entulho e carros destruídos usam **uma caixa invisível** para colisão.

### 9.4 Regras anti-bug de montagem
| Problema | Prevenção |
|---|---|
| Objeto flutuando | Raycast em 4 cantos + centro; base no ponto mais alto; **fundação** até 2 studs abaixo do mais baixo |
| Objeto atravessando o chão | Mesma amostragem; árvores enterram o tronco 1,5 stud de propósito |
| Z-fighting (faces piscando) | Deslocamento mínimo de 0,03–0,05 entre superfícies coplanares; detalhes sempre "à frente" |
| Frestas entre peças | Grade de 0,2 / arredondamento 0,05; peças de canto sobrepostas de forma controlada (mesma cor/material) |
| Sobreposição entre objetos | Grade de ocupação + raio mínimo por tipo |
| Casas em encosta íngreme | Rejeição do lote se desnível > 6 studs ou nivelamento local do terreno antes de construir |
| Objetos dentro de fendas | Máscara da fenda na grade de ocupação; destruição só pode ser aplicada por `danificar()` |

### 9.5 Desempenho da geração
- Pausa (`espera()`) a cada N operações (N ajustado pelo benchmark, ex.: 150–400).
- Nenhum cálculo repetido: alturas calculadas **uma vez** e guardadas na grade.
- Sem `:GetDescendants()` em loops; contagens feitas incrementalmente.
- Todas as Parts criadas com propriedades definidas **antes** de `Parent` (mais barato para o motor).
- Progresso impresso no Output: `[HK][Terreno] 40% (13,2 s)`.

### 9.6 Dispositivos fracos
- Detalhe concentrado nos pontos de interesse; entre eles, terreno + árvores simples.
- Neblina da `Atmosphere` esconde a borda do mapa e reduz a percepção de vazio.
- Flag `MODO_LEVE` na Config: reduz árvores em 40%, desliga partículas secundárias, reduz luzes pela metade.

---

## 10. Estrutura de pastas e scripts

### 10.1 Hierarquia no jogo
```
Workspace
└── Hawkins                       (Folder)
    ├── _Estado                   (Folder: BoolValues de etapas concluídas + IntValue Versao)
    ├── _Scripts                  (Folder — usado só se ServerScriptService não estiver disponível)
    ├── Ruas                      (Folder: Meiofio, Faixas, Postes, Semaforos, Placas, Trilhos)
    ├── Fendas                    (Folder: F1, F2, F3, F4, Cratera, Pontes, ZonasDeMorte)
    ├── Regioes                   (Folder)
    │   ├── Centro                (Models: um por prédio)
    │   ├── BairroWheeler
    │   ├── LochNora
    │   ├── Escolas
    │   ├── Laboratorio
    │   ├── Starcourt
    │   ├── TrailerPark
    │   ├── CreelHouse
    │   ├── Byers
    │   ├── Lago
    │   └── Isolados
    ├── Vegetacao                 (Folder: Arvores, ArvoresMortas, Arbustos, Cipos, Tentaculos)
    ├── Decoracao                 (Folder: Veiculos, Mobiliario, Entulho, Militar)
    ├── Efeitos                   (Folder: Emissores, Luzes, Relampago)
    └── Limites                   (Folder: ParedesInvisiveis, PlataformaEspera, Spawn)
Lighting  ← Atmosphere, ColorCorrection, Bloom, Sky (criados por script)
Terrain   ← relevo, ruas de asfalto, água, fendas, Clouds
```

### 10.2 Scripts planejados (todos ≤ 300 linhas; alvo ≤ 260 para margem)
| # | Nome | Tipo | Responsabilidade | Linhas aprox. | Depende de |
|---|---|---|---|---|---|
| 00 | `HK_00_Diagnostico` | Script | Testa APIs, `_G`, `require`, mede velocidade; imprime relatório | 180 | — |
| 01 | `HK_01_Config` | Module (ou Script que preenche `_G`) | Constantes: semente, tamanhos, paleta, orçamentos, `MODO_LEVE` | 160 | — |
| 02 | `HK_02_Layout` | Module/Script | Tabelas de dados: regiões, polilinhas de ruas e fendas, lotes, travessias | 250 | 01 |
| 03 | `HK_03_Nucleo` | Module/Script | Utilitários: `espera`, `novaPart`, arredondamento, RNG, grade de ocupação, raycast-ao-chão, sinais de etapa | 230 | 01 |
| 10 | `HK_10_Relevo` | Script | Calcula a grade de alturas (ruído + formas + corredores de rua) | 250 | 01–03 |
| 11 | `HK_11_TerrenoEscrita` | Script | Escreve o Terrain por blocos, materiais por zona, cores de material | 230 | 10 |
| 12 | `HK_12_Agua` | Script | Lago e riacho | 110 | 11 |
| 20 | `HK_20_RuasBase` | Script | Asfalto, calçadas, meio-fio, trilhas de terra, marca ocupação `rua` | 260 | 11 |
| 21 | `HK_21_RuasDetalhes` | Script | Faixas, postes, fios, semáforos, placas, trilhos e passagem de nível | 270 | 20 |
| 30 | `HK_30_FendasEscavacao` | Script | Escava F1–F4 e ramificações, materiais das paredes, marca ocupação `fenda` | 230 | 11, 20 |
| 31 | `HK_31_FendasBordas` | Script | Placas de asfalto, lábios de rocha, brilho Neon, zonas de morte | 250 | 30 |
| 32 | `HK_32_CrateraPontes` | Script | Cratera central e todas as travessias | 240 | 30 |
| 40 | `HK_40_Kit` | Module/Script | Funções de construção (paredes, janelas, telhados, fundação, `danificar`) | 280 | 03 |
| 41 | `HK_41_Casas` | Script | Bairro Wheeler + Loch Nora (lotes, variações) | 260 | 40, 32 |
| 42 | `HK_42_Centro` | Script | Fachadas do centro, delegacia, praça | 280 | 40, 32 |
| 43 | `HK_43_Escolas` | Script | Hawkins High (+ginásio interno) e Middle School | 260 | 40 |
| 44 | `HK_44_LabStarcourt` | Script | Laboratório e ruínas do Starcourt | 270 | 40 |
| 45 | `HK_45_Marcos` | Script | Creel House (interior), Byers (interior), trailer park | 290 | 40 |
| 46 | `HK_46_Isolados` | Script | Hospital, Benny's, casa de barcos, posto, cemitério | 260 | 40 |
| 47 | `HK_47_Destruicao` | Script | Aplica dano por distância às fendas em todos os modelos | 220 | 41–46 |
| 50 | `HK_50_Arvores` | Script | Árvores e arbustos por densidade de zona | 220 | 47 |
| 51 | `HK_51_Contaminacao` | Script | Árvores mortas, cipós em paredes, tentáculos das fendas | 250 | 50 |
| 52 | `HK_52_Props` | Script | Veículos, mobiliário urbano, camada militar | 270 | 47 |
| 60 | `HK_60_Limites` | Script | Paredes invisíveis, zonas de morte (respawn), plataforma de espera, spawn | 150 | 32 |
| 70 | `HK_70_Iluminacao` | Script | Lighting, Atmosphere, Clouds, pós-processamento, Sky | 140 | 00 |
| 71 | `HK_71_Efeitos` | Script | Emissores de esporos, luzes da cratera, ciclo de relâmpago | 200 | 32, 70 |
| 72 | `HK_72_EfeitosCliente` | LocalScript (opcional) | Intensificação de cor perto das fendas | 120 | 71 |
| 80 | `HK_80_Otimizacao` | Script | Passada final de propriedades e relatório de orçamento | 150 | todas |
| 90 | `HK_90_Inspecao` | Script | Verifica flutuação, sobreposição, desancoragem, contagens; lista problemas | 250 | todas |

**Total:** ~29 scripts, ~6.600 linhas no total, nenhum acima de 300.

### 10.3 Comunicação entre scripts
1. **Dados compartilhados:** `_G.Hawkins = { Config, Layout, Nucleo, Kit, Grade, Ocupacao }`.
   Se `require` funcionar, os itens 01/02/03/40 serão `ModuleScript` e `_G` ficará só com a grade
   (dados gerados). Decisão tomada pela Etapa 0.
2. **Ordem de execução:** o Roblox **não garante** a ordem em que Scripts iniciam. Cada script começa com
   `aguardarEtapa("NomeDaEtapa")`, que espera um `BoolValue` em `Workspace.Hawkins._Estado` ficar `true`,
   e termina com `concluirEtapa("MinhaEtapa")`. Isso funciona mesmo sem `_G`/`require`.
3. **Nomes fixos e compartilhados** (contrato entre scripts — não renomear):
   - Pastas: as da árvore 10.1.
   - Etapas: `E01_Config`, `E02_Layout`, `E03_Nucleo`, `E10_Relevo`, `E11_Terreno`, `E12_Agua`,
     `E20_RuasBase`, `E21_RuasDetalhes`, `E30_Fendas`, `E31_Bordas`, `E32_Cratera`, `E40_Kit`,
     `E41_Casas` ... `E47_Destruicao`, `E50_Arvores`, `E51_Contaminacao`, `E52_Props`, `E60_Limites`,
     `E70_Iluminacao`, `E71_Efeitos`, `E80_Otimizacao`, `E90_Inspecao`.
   - Prefixo de log: `[HK][<Etapa>]`.
4. **Plano B total** (sem `_G` e sem `require`): cada script recebe um bloco de constantes duplicado
   (marcado `-- SINCRONIZAR COM HK_01_Config`) e usa **raycast** para obter alturas, sem depender da grade.

### 10.4 No repositório
```
hawkins/
├── docs/PLANEJAMENTO.md          (este documento)
├── scripts/                      (etapas futuras, um arquivo por script, nome = nome no jogo)
└── docs/RELATORIOS/              (colar aqui o Output de cada teste, para referência)
```
O arquivo `script.lua` existente na raiz **não faz parte deste projeto** e não será modificado.

---

## 11. Ordem ideal das próximas etapas

| Etapa | Entregas | Critério de aceite (verificado por você no Studio Lite) |
|---|---|---|
| **0. Diagnóstico** | `HK_00_Diagnostico` | Relatório no Output com OK/FALHA por API e tempos de benchmark. **Decide:** módulos vs `_G`, `WriteVoxels` vs `FillBlock`, resolução do terreno |
| **1. Fundação** | 01, 02, 03 | `_Estado` criado, `E01–E03 = true`, sem erros |
| **2. Terreno e relevo** | 10, 11, 12 | Terreno navegável, sem degraus, lago com água, tempo de geração anotado |
| **3. Organização urbana** | 20, 21 | Ruas acompanham o relevo; nenhuma Part de rua flutuando/enterrada (checagem visual + 90 parcial) |
| **4. Fendas** | 30, 31, 32 | 4 fendas + cratera; todas as travessias funcionam; zonas de morte respawnam |
| **5. Construções** | 40 → 41 → 42 → 43 → 44 → 45 → 46 → 47 | Cada script testado isoladamente; contagem de Parts dentro do orçamento da região |
| **6. Vegetação e decoração** | 50, 51, 52 | Nenhuma árvore em rua/casa/fenda; total de Parts ≤ 18.000 |
| **7. Física e colisões** | 60 + revisão das propriedades | Percorrer todas as regiões sem travar em detalhes; sem cair fora do mapa |
| **8. Iluminação e efeitos** | 70, 71, (72) | Visual aprovado; FPS estável no seu aparelho |
| **9. Otimização** | 80 + ajustes de orçamento / `MODO_LEVE` | Medição de FPS e memória antes/depois (Developer Console, se acessível) |
| **10. Inspeção final** | 90 + correções | Relatório da inspeção sem pendências críticas |

**Regras de processo:**
- Cada etapa entrega scripts **completos**, com contagem de linhas, local de inserção e etapa de que dependem.
- Não avançamos de etapa sem o Output do teste da anterior (eu não tenho como executar o Studio Lite).
- Correções de bugs entram como nova versão do script inteiro (nunca "trecho para colar no meio").

---

## 12. Riscos, limitações e informações faltantes

### 12.1 Riscos técnicos
| Risco | Probabilidade | Mitigação |
|---|---|---|
| Studio Lite usa interpretador lento → geração demorada | Média | Resolução ajustável; `WriteVoxels` se disponível; pausas; `MODO_LEVE` |
| `require`/`_G` indisponíveis ou isolados por script | Média | Plano B com constantes duplicadas + raycast |
| Timeout de execução de script | Média | Pausas frequentes; trabalho dividido em blocos |
| Terrain gerado não persiste ao salvar | Alta (o FAQ diz que não importa) | Regeneração a cada execução (já é o plano) |
| Celulares fracos com FPS baixo | Média | Orçamento rígido, sombras desligadas em detalhes, `MODO_LEVE` |
| Iluminação diferente do previsto (tecnologia de luz fixada pela experiência) | Média | Calibrar valores na Etapa 8 com prints/descrição |
| Atualizações do Studio Lite mudarem APIs/limites | Baixa–Média | Diagnóstico reexecutável a qualquer momento |
| Remoção por direitos autorais (Netflix) | Média se publicado com nomes/logos | Sem logos/áudio oficiais; letreiros configuráveis |
| Áudio: IDs privados não tocam | Alta | Som opcional e desacoplado |
| Fendas cortando o mapa em ilhas | Baixa (planejado) | Tabela de travessias + teste de percurso na Etapa 4 |

### 12.2 Limitações assumidas
- Sem meshes importadas, sem Unions, sem SurfaceAppearance, sem plugins e sem ferramentas externas.
- Formas orgânicas (tentáculos, rochas) serão aproximadas com primitivas — boa leitura de longe, simples de perto.
- Fidelidade à série limitada pela ausência de mapa oficial; a geografia é adaptação.
- Não posso executar nem visualizar o Studio Lite: toda validação depende do Output e de prints que você enviar.

### 12.3 Informações que faltam (preciso que você responda)
1. **Dispositivo de teste** (celular/tablet/PC e modelo aproximado) — define o orçamento real.
2. **Jogabilidade:** só exploração, ou haverá inimigos, missões, NPCs, itens? Isso muda espaços e colisões.
3. **Avatar:** R15 ou R6? Pulo/velocidade padrão ou alterados?
4. **Publicação:** o mapa ficará dentro do Studio Lite ou será levado depois ao Roblox Studio desktop?
   (Se for ao desktop, dá para "assar" o mapa gerado e usar recursos que o Lite não tem.)
5. **Nomes reais nos letreiros** ("Melvald's", "Starcourt") ou variantes, por causa do risco de direitos autorais?
6. **Camada militar da 5ª temporada:** incluir ou não?
7. **Horário:** fim de tarde fixo, noite fixa, ou ciclo dia/noite?
8. **Quantidade de jogadores simultâneos** esperada.
9. Se você tiver **capturas de tela de referência** de cenas específicas (fendas no fim da T4, Creel House,
   centro), elas aumentam muito a fidelidade das próximas etapas.

---

## 13. Fontes consultadas
- Studio Lite Tips and FAQ — Fórum de desenvolvedores do Roblox: https://devforum.roblox.com/t/studio-lite-tips-and-faq/3191419
- Página da experiência Studio Lite: https://roblox.com/games/10959918411/Studio-Lite
- Netflix Tudum — recap da 4ª temporada: https://www.netflix.com/tudum/articles/stranger-things-season-4-recap
- Den of Geek — final da 4ª temporada explicado: https://www.denofgeek.com/tv/stranger-things-season-4-ending-explained/
- /Film — "Welcome To The New Hawkins": https://www.slashfilm.com/914016/stranger-things-season-4-volume-2-ending-explained-welcome-to-the-new-hawkins
- Looper — plano de Vecna: https://looper.com/914872/stranger-things-4-vol-2-finally-reveals-vecnas-master-plan
- Netflix Tudum — trailer/teaser da 5ª temporada: https://www.netflix.com/tudum/articles/stranger-things-season-5-trailer
- ComicBook — quarentena do Mundo Invertido na T5: https://comicbook.com/tv-shows/feature/stranger-things-season-5-upside-down-quarantine-twist-makes-no-sense/
- Stranger Things Wiki (Fandom) — Temporada 5: https://strangerthings.fandom.com/wiki/Stranger_Things/Season_5

> Observação: as páginas do fórum do Roblox não puderam ser abertas diretamente neste ambiente (bloqueio de
> rede); os fatos do Studio Lite vêm dos trechos indexados pela busca. Recomenda-se reler o tópico do FAQ
> antes da Etapa 0 para conferir se os limites mudaram.
