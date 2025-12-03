# Datos
D <- 12000     # Demanda anual
S <- 450       # Costo por pedido
H <- 6         # Costo de mantenimiento

# EOQ
EOQ <- sqrt((2 * D * S) / H)
EOQ

# Costos para graficar
Q <- seq(100, 3000, by=50)
CO <- (D / Q) * S
CM <- (Q / 2) * H
CT <- CO + CM

# Gráfica
plot(Q, CT, type="l", lwd=2, xlab="Cantidad (Q)", ylab="Costo",
     main="Costo Total del EOQ")
lines(Q, CO, col="blue", lwd=2)
lines(Q, CM, col="red", lwd=2)
abline(v=EOQ, col="darkgreen", lwd=2)
text(EOQ, max(CT)*0.9, paste("EOQ =", round(EOQ,2)), pos=4)
