# Exemple pédagogique assisté par IA — données fictives.
import pandas as pd

data = pd.DataFrame({"produit": ["A", "B", "B", "C"], "prix": [10, 20, 20, None]})
data = data.drop_duplicates()
data["prix"] = data["prix"].fillna(data["prix"].median())
print(data)
