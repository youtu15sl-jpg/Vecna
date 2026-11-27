# Regras obrigatórias do projeto Hawkins (revisão 2)

Estas regras foram definidas pelo usuário e valem para **todas** as etapas, sem exceção.
Complementam o [PLANEJAMENTO.md](PLANEJAMENTO.md), que continua válido (coordenadas, regiões, escala, orçamento).

## 1. Orientação passo a passo
Toda entrega informa: nome exato de cada objeto/script/pasta; tipo (Script, LocalScript, ModuleScript);
caminho exato no Explorer; o que criar antes; como criar, passo a passo; se algo anterior deve ser
substituído, apagado ou mantido; dependências; como instalar e testar; resultado visual e funcional esperado.
Nunca "coloque no servidor" sem caminho. Nunca presumir conhecimento técnico.

## 2. Formato obrigatório de cada entrega
```
ETAPA E NÚMERO:
OBJETIVO:
O QUE SERÁ CRIADO:
ONDE COLOCAR:
OBJETOS E PASTAS NECESSÁRIOS:
CÓDIGO COMPLETO:
INSTALAÇÃO PASSO A PASSO:
DEPENDÊNCIAS:
COMO TESTAR:
RESULTADO ESPERADO:
POSSÍVEIS ERROS E SOLUÇÕES:
```
Mais de um script → instalação explicada separadamente para cada um.

## 3. Limite de código
**Máximo 300 linhas por script**, contando comentários e linhas vazias. Informar a contagem de cada um.
Código sempre completo; sem pseudocódigo nem trechos faltando.

## 4. Organização e segurança
Pastas claras e nomes consistentes; geradores não duplicam objetos ao rodar de novo; não apagar
sistemas sem analisar dependências; preservar coordenadas; evitar scripts monolíticos.

## 5. Física e colisões (prioridade máxima)
- Tudo que é sólido colide (paredes, casas, muros, fachadas, colunas, rochas, barreiras).
- Só decoração sem função física fica sem colisão. **Nunca** desligar colisão de construções inteiras.
- Colisores simplificados são permitidos desde que a estrutura continue sólida.
- Tudo estático **ancorado** (carros, árvores, postes, destroços, pedras).
- Verificar flutuação, objetos enterrados, sobreposições e colisões defeituosas.

## 6. Qualidade visual
Respeitar coordenadas, escala, relevo e relação com ruas/vizinhança; sem repetição indiscriminada;
sem blocos genéricos quando é possível fazer melhor; sem regiões vazias; "gerado" não é "concluído".

## 7. Desempenho (celular)
Poucas Parts, luzes e partículas; sem física desnecessária; sem loops constantes para objetos estáticos;
LOD/carregamento por região e StreamingEnabled apenas se disponíveis.

## 8. Materiais
Material adequado a cada superfície; evitar textura esticada, repetição evidente e cores artificiais.

## 9. Testes
Verificação lógica e técnica após cada etapa; diagnóstico com nome do objeto, região e motivo.
**Nunca afirmar teste no jogo sem execução real**; separar o que foi verificado do que depende de teste manual.

## 10. Trabalho interativo
Uma etapa por vez; esperar confirmação antes de avançar; correções = versão completa dos scripts afetados,
com instrução exata do que substituir; simplificar quando o usuário estiver perdido.

## 11. Preservação do projeto
Hawkins pós-rupturas: relevo real, ruas, construções externas detalhadas, **quatro grandes rupturas**,
contaminação orgânica, vegetação, destruição, veículos, destroços e **presença militar** (agora obrigatória).
Não virar um apocalipse genérico.
