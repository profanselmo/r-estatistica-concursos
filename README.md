# Gráficos de Estatística em R para Concursos

Scripts em R que reproduzem os gráficos usados nas aulas do
[Estatística para Concurso](https://estatisticaparaconcurso.com).
Cada arquivo é comentado linha a linha e roda sem pacotes externos,
salvo quando indicado.

## Distribuições

### Normal com área sombreada

Visualiza P(a < X < b). O intervalo de -1,96 a 1,96 concentra 95%
da área e aparece com frequência em questões de intervalo de confiança
de Cebraspe e FGV.

![Normal com área sombreada](img/normal-area-sombreada.png)

Código: [`distribuicoes/normal-area-sombreada.R`](distribuicoes/normal-area-sombreada.R)

## Como usar

1. Baixe o arquivo `.R` do tema desejado
2. Abra no R ou RStudio
3. Ajuste o diretório de trabalho para a raiz do repositório:
   `setwd("caminho/para/r-estatistica-concursos")`
4. Altere os parâmetros no início do script (média, desvio, limites)
5. Execute com `source("distribuicoes/nome-do-arquivo.R")`

## Licença

MIT. Uso livre em aulas, materiais e apresentações.
Atribuição é bem-vinda, não obrigatória.

---

Prof. Anselmo Alves | Estatístico | CONRE 9743