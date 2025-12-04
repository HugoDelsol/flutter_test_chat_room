// Cette classe sert à stocker des données "globales" accessibles depuis toute l'application.
// Les membres sont déclarés `static const` pour pouvoir y accéder directement via la classe,
// sans avoir besoin de créer une instance de GlobalData.
//
// Exemple d'utilisation :
//   GlobalData.user_id       -> pour récupérer l'ID de l'utilisateur actuel
//   GlobalData.base_url      -> pour accéder à l'URL de base de l'API
//
// Utilité :
// 1. Centraliser les constantes et valeurs partagées dans l'application.
// 2. Faciliter la maintenance en modifiant la valeur à un seul endroit.
// 3. Éviter de passer ces valeurs partout dans les paramètres des fonctions.

class GlobalData {

  static const String user_id = "gxVuIy4xYnNjIKuFQsrU3efL7gN2";   // ID de l'utilisateur courant
  static const String base_url = "us-central1-messaging-backend-m2i.cloudfunctions.net";  // URL de base pour les appels API

}

//CREER UN WIDGET POUR SUPPRESSION DES SERVEURS
//VARIABLE DYNAMIQUE DE L'UID DANS GLOBAL DATA
//METTRE LE NOM DU SERVEUR SELECTIONNER A LA PLACE DE I LOVE YOUR MOTHER CATS