# Exemple pédagogique assisté par IA — recherche par mots-clés.
documents = ["Analyse des données", "Usinage des composites",
             "Nettoyage des données", "Programmation Java"]
mot = "données"
for document in documents:
    if mot.lower() in document.lower():
        print(document)
