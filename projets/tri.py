# Exemple pédagogique assisté par IA : tri par insertion
nombres = [8, 3, 5, 1, 4]

for i in range(1, len(nombres)):
    valeur = nombres[i]
    j = i - 1
    while j >= 0 and nombres[j] > valeur:
        nombres[j + 1] = nombres[j]
        j -= 1
    nombres[j + 1] = valeur

print(nombres)
