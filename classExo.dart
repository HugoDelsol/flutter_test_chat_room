import "package:flutter/material.dart";

class Animal {
  final String name;
  final String spacies;
  final int age;
  final String move;

  Animal({
    required this.name,
    required this.spacies,
    required this.age,
    required this.move,
  });

  void speak() {
    print("Le ${spacies} ${name} dit bonjour");
  }

  void runAfter(Animal target) {
    print(
      "Le ${spacies} ${name} ${move} sur le ${target.spacies} ${target.name}",
    );
  }
}

Animal chat = Animal(
  name: "Miaou",
  spacies: "chat",
  age: 78,
  move: "saute",
);

Animal chien = Animal(
  name: "Rex",
  spacies: "chien",
  age: 27,
  move: "court",
);

/* void main() {
  chien.runAfter(chat);
  chat.runAfter(chien);
} */

///////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////

class Livre {
  String titre;
  String auteur;
  int annee;
  bool estEmprunte = false;
  String? emprunterPar;

  Livre({
    required this.titre,
    required this.auteur,
    required this.annee,
    required this.emprunterPar
  });

  void emprunter(String target) {
    estEmprunte = true;
    emprunterPar = target;
    print("Le livre ${titre} a été emprunté par ${target}");
  }

  void rendre() {
    estEmprunte = false;
    print("Le livre ${titre} a été rendu par ${emprunterPar}");
    emprunterPar = null;
  }
}

class Lecteur {
  String name;
  List<Livre> livresEmpruntes = [];

  Lecteur({
    required this.name,
  });

  void emprunterLivre(Livre livre) {
    if (livre.estEmprunte == false) {
      livresEmpruntes.add(livre);
      livre.emprunter(name);      
    } else {
      print("${name} veux prendre le livre ${livre.titre}, mais il est deja emprunté par ${livre.emprunterPar}");
    }
  }

  void rendreLivre(Livre livre) {
    if (livresEmpruntes.contains(livre)) {
      livresEmpruntes.remove(livre);
      livre.rendre();
    } else {
      print("Ce livre n'a pas été emprunté par ce lecteur");
    }
  }
}

// Livres
Livre livre1 = Livre(
  titre: "Voyage",
  auteur: "Perdie",
  annee: 2008,
  emprunterPar : null,
);
Livre livre2 = Livre(
  titre: "Flutter pour tous",
  auteur: "Martin",
  annee: 2021,
  emprunterPar : null,
);
Livre livre3 = Livre(
  titre: "Dart avancé",
  auteur: "Sophie",
  annee: 2019,
  emprunterPar : null,
);

// Lecteurs
Lecteur lecteur1 = Lecteur(
  name: "Jean",
);
Lecteur lecteur2 = Lecteur(
  name: "Alice",
);
Lecteur lecteur3 = Lecteur(
  name: "Marc",
);

void main() {
  // Emprunter
  lecteur1.emprunterLivre(livre1); // Jean emprunte "Voyage"
  lecteur2.emprunterLivre(livre1); // Alice essaie le même livre

  // Rendre
  lecteur1.rendreLivre(livre1); // Jean rend "Voyage"
  lecteur2.emprunterLivre(livre1); // Maintenant Alice peut l'emprunter

  lecteur3.emprunterLivre(livre3);
  lecteur1.emprunterLivre(livre3);
}
