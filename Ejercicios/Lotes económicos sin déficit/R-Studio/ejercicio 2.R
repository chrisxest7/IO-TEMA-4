# Datos
D <- 25000    # Demanda anual
S <- 800      # Costo por pedido
H <- 5        # Costo de mantenimiento por unidad por año

# EOQ
EOQ <- sqrt((2 * D * S) / H)
EOQ

# Rango de cantidades para graficar
Q <- seq(200, 6000, by = 100)

# Costos
CO <- (D / Q) * S      # Costo de ordenar
CM <- (Q / 2) * H      # Costo de mantener
CT <- CO + CM          # Costo total

# Gráfica
plot(Q, CT, type = "l", lwd = 2,
     xlab = "Cantidad (Q)", ylab = "Costo",
     main = "Costo Total del EOQ (Ejercicio 2)")
lines(Q, CO, lwd = 2)
lines(Q, CM, lwd = 2)
abline(v = EOQ, lwd = 2, lty = 2)
text(EOQ, max(CT)*0.9, paste("EOQ =", round(EOQ, 2)), pos = 4)
