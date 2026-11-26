# Analyse de la délamination selon la vitesse d’avance
# Projet de portfolio | Amani Mahdi | Données entièrement simulées
# Exécuter : Rscript projets/analyse-delamination.R
# Dépendances : R de base. Les fichiers de sortie sont écrits dans resultats-delamination/.

set.seed(1426)
vitesses <- c(120, 150, 180)
n <- 18L
# Les moyennes et la dispersion ci-dessous sont des hypothèses de simulation.
donnees <- data.frame(
  avance = factor(rep(vitesses, each = n), levels = vitesses),
  indice = rnorm(n * length(vitesses), mean = rep(c(1.08, 1.15, 1.22), each = n), sd = 0.025)
)

modele <- aov(indice ~ avance, data = donnees)
cat("Données simulées. L’écart entre groupes est imposé par la simulation.
")
print(aggregate(indice ~ avance, data = donnees, FUN = mean))
print(summary(modele))
print(TukeyHSD(modele))
cat("
Normalité des résidus (Shapiro-Wilk)
")
print(shapiro.test(residuals(modele)))
cat("
Homogénéité des variances (Fligner-Killeen)
")
print(fligner.test(indice ~ avance, data = donnees))

sortie <- "resultats-delamination"
dir.create(sortie, showWarnings = FALSE)
write.csv(donnees, file.path(sortie, "donnees-simulees.csv"), row.names = FALSE)
png(file.path(sortie, "delamination.png"), width = 1000, height = 650, res = 115)
boxplot(indice ~ avance, data = donnees, col = "#dbf6a3",
        xlab = "Vitesse d’avance (mm/min)", ylab = "Indice de délamination",
        main = "Délamination à l’entrée du trou (simulation)")
stripchart(indice ~ avance, data = donnees, vertical = TRUE, method = "jitter",
           pch = 16, col = "#315c4a", add = TRUE)
dev.off()
