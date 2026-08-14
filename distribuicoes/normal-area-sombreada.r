# =============================================================
# Curva Normal com area sombreada
# Autor: Prof. Anselmo Alves | estatisticaparaconcurso.com
# Objetivo: visualizar P(a < X < b) em uma distribuicao normal
# Nao exige nenhum pacote externo (usa apenas R base)
# =============================================================

# --- 1. Parametros da distribuicao ---------------------------
media  <- 0    # media da distribuicao (mu)
desvio <- 1    # desvio padrao (sigma). Normal padrao: mu=0, sigma=1

# --- 2. Limites da area que queremos sombrear ----------------
a <- -1.96     # limite inferior
b <-  1.96     # limite superior
# Entre -1,96 e 1,96 esta 95% da area. E o valor mais cobrado em prova.

# --- 3. Eixo x: 4 desvios para cada lado ---------------------
x <- seq(media - 4 * desvio, media + 4 * desvio, length.out = 1000)
y <- dnorm(x, mean = media, sd = desvio)   # densidade em cada ponto

# --- 4. Salvar a figura em PNG -------------------------------
png("img/normal-area-sombreada.png", width = 1400, height = 800, res = 150)

# --- 5. Grafico base -----------------------------------------
plot(x, y,
     type = "l",              # linha
     lwd  = 2,                # espessura da linha
     col  = "#0C447C",        # azul da marca
     xlab = "Valores de X",
     ylab = "Densidade",
     main = "Distribuicao Normal: area entre -1,96 e 1,96",
     bty  = "n")              # remove a moldura do grafico

# --- 6. Sombrear a area entre a e b --------------------------
xs <- seq(a, b, length.out = 500)          # so o trecho de interesse
ys <- dnorm(xs, mean = media, sd = desvio)

polygon(c(a, xs, b),          # fecha o poligono no eixo x
        c(0, ys, 0),
        col    = "#0C447C33", # mesmo azul com transparencia
        border = NA)

# --- 7. Marcar os limites ------------------------------------
abline(v = c(a, b), lty = 2, col = "#C2185B")  # linhas tracejadas

# --- 8. Calcular e exibir a probabilidade --------------------
prob <- pnorm(b, media, desvio) - pnorm(a, media, desvio)

text(x = media,
     y = max(y) / 3,
     labels = paste0("P(", a, " < X < ", b, ") = ", round(prob, 4)),
     cex = 1.1)

dev.off()   # fecha o arquivo PNG

# --- 9. Resultado no console ---------------------------------
cat("Probabilidade calculada:", round(prob, 4), "\n")
# Saida esperada: 0.95