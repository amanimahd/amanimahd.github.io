-- Exemple pédagogique assisté par IA — données fictives.
-- Schéma en étoile simplifié et agrégation analytique.
CREATE TABLE produit (id INTEGER PRIMARY KEY, categorie VARCHAR(30));
CREATE TABLE periode (id INTEGER PRIMARY KEY, annee INTEGER, mois INTEGER);
CREATE TABLE fait_vente (
    produit_id INTEGER REFERENCES produit(id),
    periode_id INTEGER REFERENCES periode(id),
    montant DECIMAL(10,2)
);
INSERT INTO produit VALUES (1,'Sport'),(2,'Camping');
INSERT INTO periode VALUES (1,2026,1),(2,2026,2);
INSERT INTO fait_vente VALUES (1,1,200),(2,1,240),(1,2,300);
SELECT p.categorie, t.annee, SUM(v.montant) AS total
FROM fait_vente v
JOIN produit p ON p.id=v.produit_id
JOIN periode t ON t.id=v.periode_id
GROUP BY p.categorie,t.annee;
