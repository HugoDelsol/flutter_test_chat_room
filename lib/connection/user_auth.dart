import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:test_flutter_android/connection/user_service.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  // Assurez-vous d'avoir une instance de UserService
  final UserService _userService = UserService();

  User? get user => _auth.currentUser;

  Future<User?> signUp(String name, String email, String password) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      User? user = result.user;

      // Créer l'utilisateur dans le backend (assertion non-nulle justifiée après création)
      await _userService.createUserInBackend(user!);

      if (user != null) {
        await user.updateDisplayName(name);
        await user.reload();
        user = FirebaseAuth.instance.currentUser;
      }

      return user;
    } catch (e) {
      print("Erreur d'inscription Firebase: $e");
      return null;
    }
  }

  Future<User?> signIn(
    String email,
    String password,
    BuildContext context,
  ) async {
    try {
      // 1. Authentification Firebase
      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      User? user = result.user;
      print(user?.uid);

      // 2. Vérification de l'existence dans l'API Backend
      try {
        // 🎯 L'appel qui lance l'exception (404) doit être dans le TRY
        // Si user est null ici, c'est une erreur logique, donc '!' est acceptable.
        await _userService.fetchUserInBackend(user!.uid);
      } catch (e) {
        // 🚨 CATCH CIBLE : Intercepte l'erreur 404 du backend
        print("Erreur backend (probablement 404): $e");

        // Déconnexion de Firebase
        await _auth.signOut();

        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("L'inscription est requise avant la connexion."),
            ),
          );
          Navigator.pushNamed(context, "/register");
        }

        return null; // Échec de la connexion (non trouvé dans le backend)
      }

      // Si on arrive ici, l'utilisateur est dans Firebase ET dans le backend.
      print("Connexion reussie");
      return result.user;
    } on FirebaseAuthException catch (e) {
      // 3. CATCH EXTERNEL CIBLÉ : Gère les erreurs d'authentification Firebase (mot de passe invalide)
      print("Erreur de connexion Firebase: ${e.code}");

      if (context.mounted) {
        String message = "Erreur de connexion.";
        if (e.code == 'user-not-found' || e.code == 'wrong-password') {
          message = "Email ou mot de passe invalide.";
        } else if (e.code == 'too-many-requests') {
          message = "Trop de tentatives. Veuillez réessayer plus tard.";
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(message)),
        );
      }
      return null;
    } catch (e) {
      // 4. CATCH GÉNÉRIQUE : Autres erreurs (réseau, etc.)
      print("Erreur login générique : $e");
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Une erreur inattendue est survenue.")),
        );
      }
      return null;
    }
  }
}
