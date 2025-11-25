import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'controllers/auth_controller.dart';
import 'views/login_view.dart';
import 'views/home_view.dart';
import 'firebase_options.dart'; // 🔹 Assure-toi que ce fichier existe

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const TPFlutterWeb());
}

class TPFlutterWeb extends StatelessWidget {
  const TPFlutterWeb({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "TPFlutter Web",
      home: StreamBuilder(
        stream: AuthController.instance.authStateChanges,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          if (snapshot.hasData) {
            // L'utilisateur est connecté
            return const HomeView();
          }

          // L'utilisateur n'est pas connecté
          return const LoginView();
        },
      ),
    );
  }
}
