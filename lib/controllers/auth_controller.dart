import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthController {
  // 🔹 Singleton
  static final AuthController instance = AuthController._internal();
  AuthController._internal();

  final FirebaseAuth _auth = FirebaseAuth.instance;

  // 🔹 Stream pour savoir si l'utilisateur est connecté
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // ================================================================
  // LOGIN EMAIL
  // ================================================================
  Future<void> loginWithEmail(
      BuildContext context, String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
    } catch (e) {
      _showError(context, "Erreur Login : $e");
    }
  }

  // ================================================================
  // REGISTER EMAIL
  // ================================================================
  Future<void> registerWithEmail(
      BuildContext context, String email, String password) async {
    try {
      await _auth.createUserWithEmailAndPassword(
          email: email, password: password);
    } catch (e) {
      _showError(context, "Erreur Inscription : $e");
    }
  }

  // ================================================================
  // GOOGLE LOGIN (WEB)
  // ================================================================
  Future<void> loginWithGoogle(BuildContext context) async {
    try {
      final provider = GoogleAuthProvider();
      provider.setCustomParameters({'prompt': 'select_account'});
      await _auth.signInWithPopup(provider);
    } catch (e) {
      _showError(context, "Erreur Google : $e");
    }
  }

  // ================================================================
  // FACEBOOK LOGIN (WEB)
  // ================================================================
  Future<void> loginWithFacebook(BuildContext context) async {
    try {
      final provider = FacebookAuthProvider();
      await _auth.signInWithPopup(provider);
    } catch (e) {
      _showError(context, "Erreur Facebook : $e");
    }
  }

  // ================================================================
  // X / TWITTER LOGIN (WEB)
  // ================================================================
  Future<void> loginWithX(BuildContext context) async {
    try {
      final provider = TwitterAuthProvider();
      await _auth.signInWithPopup(provider);
    } catch (e) {
      _showError(context, "Erreur X / Twitter : $e");
    }
  }

  // ================================================================
  // LOGOUT
  // ================================================================
  Future<void> logout() async {
    await _auth.signOut();
  }

  // ================================================================
  // POPUP D'ERREUR
  // ================================================================
  void _showError(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }
}
