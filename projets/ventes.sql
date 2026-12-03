-- Exemple pédagogique assisté par IA : données fictives
CREATE TABLE ventes (
    categorie VARCHAR(30),
    quantite INTEGER,
    prix DECIMAL(8,2)
);
INSERT INTO ventes VALUES
('Sport', 4, 50),
('Camping', 3, 80),
('Sport', 6, 50),
('Camping', 2, 80);

-- Chiffre d'affaires par catégorie
SELECT categorie, SUM(quantite * prix) AS montant
FROM ventes
GROUP BY categorie;
