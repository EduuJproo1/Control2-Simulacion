# 1. Definir parámetros 
a <- 17
c <- 43
m <- 100
n_seq <- 100
X0 <- 1 # Semilla elegida

# 2. Generar valores LCG
X <- numeric(n_seq + 1)
X[1] <- X0
for (i in 1:n_seq) {
  X[i + 1] <- (a * X[i] + c) %% m
}
X_pseudo <- X[-1] # Quitar la semilla inicial

# 3. Normalizar a [0, 1)
U <- X_pseudo / m

# 4. Transformar en nucleótidos
nucleotidos <- ifelse(U < 0.25, "A",
                      ifelse(U < 0.50, "C",
                             ifelse(U < 0.75, "T", "G")))

# 5. Construir y mostrar secuencia
secuencia_final <- paste(nucleotidos, collapse = "")
print(secuencia_final)