# Exemple pédagogique assisté par IA — jeu de données Iris.
from sklearn.datasets import load_iris
from sklearn.model_selection import train_test_split
from sklearn.tree import DecisionTreeClassifier

X, y = load_iris(return_X_y=True)
X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.3, random_state=42, stratify=y
)
modele = DecisionTreeClassifier(max_depth=3, random_state=42)
modele.fit(X_train, y_train)
print("Exactitude :", modele.score(X_test, y_test))
