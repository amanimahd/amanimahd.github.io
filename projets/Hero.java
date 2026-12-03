// Exemple pédagogique assisté par IA — classe Java autonome.
// javac Hero.java puis java Hero
public class Hero {
    String nom;
    int vie;

    Hero(String nom) {
        this.nom = nom;
        this.vie = 100;
    }

    void recevoirDegats(int degats) {
        vie = Math.max(0, vie - degats);
    }

    public static void main(String[] args) {
        Hero joueur = new Hero("Joueur");
        joueur.recevoirDegats(20);
        System.out.println(joueur.nom + " : " + joueur.vie + " PV");
    }
}
