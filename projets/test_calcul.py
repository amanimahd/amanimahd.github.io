# Exemple pédagogique assisté par IA — test unitaire.
import unittest

def montant(quantite, prix):
    return quantite * prix

class TestMontant(unittest.TestCase):
    def test_vente(self):
        self.assertEqual(montant(4, 50), 200)

if __name__ == "__main__":
    unittest.main()
