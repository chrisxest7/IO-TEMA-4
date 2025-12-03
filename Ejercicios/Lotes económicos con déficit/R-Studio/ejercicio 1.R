# Datos
D <- 10000   # Demanda anual
S <- 500     # Costo por pedido
H <- 4       # Costo de mantenimiento por unidad por año
P <- 20      # Costo de faltante por unidad por año

# EOQ con déficit (backorders)
EOQ <- sqrt((2 * D * S * (H + P)) / (H * P))
EOQ

# Niveles óptimos de inventario máximo y faltante máximo
I_max <- (P / (H + P)) * EOQ   # Inventario máximo
B_max <- (H / (H + P)) * EOQ   # Máximo backorder (déficit)
I_max
B_max

# Rango de cantidades para graficar
Q <- seq(200, 4000, by = 100)

# Proporciones óptimas de inventario y déficit para cada Q
Imax_Q <- (P / (H + P)) * Q
Bmax_Q <- (H / (H + P)) * Q

# Promedios en el ciclo
Inv_prom <- Imax_Q^2 / (2 * Q)   # Inventario promedio
Back_prom <- Bmax_Q^2 / (2 * Q)  # Déficit promedio

# Costos
CO <- (D / Q) * S                # Costo de ordenar
CH <- H * Inv_prom               # Costo de mantener
CS <- P * Back_prom              # Costo de faltante
CT <- CO + CH + CS               # Costo total

# Gráfica
plot(Q, CT, type = "l", lwd = 2,
     xlab = "Cantidad (Q)", ylab = "Costo",
     main = "Costo Total con Déficit (Ejercicio 1)")
lines(Q, CO, lwd = 2)
lines(Q, CH, lwd = 2)
lines(Q, CS, lwd = 2)
abline(v = EOQ, lwd = 2, lty = 2)
text(EOQ, max(CT) * 0.9,
     paste("Q* =", round(EOQ, 2)), pos = 4)
