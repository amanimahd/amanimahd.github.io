# Exemple pédagogique assisté par IA : données fictives
import pandas as pd
import matplotlib.pyplot as plt

data = pd.DataFrame({
    "categorie": ["Sport", "Camping", "Sport", "Camping"],
    "quantite": [4, 3, 6, 2],
    "prix": [50, 80, 50, 80]
})
data["montant"] = data["quantite"] * data["prix"]
ventes = data.groupby("categorie")["montant"].sum()
print(ventes)
ventes.plot(kind="bar")
plt.title("Ventes par catégorie (simulation)")
plt.ylabel("Montant ($)")
plt.tight_layout()
plt.show()
