# Exemple pédagogique assisté par IA : XML fictif
import xml.etree.ElementTree as ET

xml = """<produits>
  <produit><nom>Ballon</nom><prix>25</prix></produit>
  <produit><nom>Raquette</nom><prix>50</prix></produit>
</produits>"""

racine = ET.fromstring(xml)
for produit in racine.findall("produit"):
    print(produit.findtext("nom"), produit.findtext("prix"))
