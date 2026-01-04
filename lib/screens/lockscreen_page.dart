import 'package:flutter/material.dart';
import '../widgets/menu_bubble.dart';
import '../constants/app_sizes.dart';
import '../constants/app_colors.dart';
import '../services/auth_service.dart';

class LockScreenPage extends StatefulWidget {
  const LockScreenPage({super.key});

  @override
  State<LockScreenPage> createState() => _LockScreenPageState();
}

class _LockScreenPageState extends State<LockScreenPage> {
  // Les contrôleurs capturent le texte en temps réel
  final TextEditingController _userController = TextEditingController();
  final TextEditingController _passController = TextEditingController();
  final AuthService _authService = AuthService();

  @override
  void dispose() {
    _userController.dispose();
    _passController.dispose();
    super.dispose();
  }

  void _onLoginPressed() {
    // DEBUG: Affiche dans la console ce que Flutter voit

    final isValid = _authService.isValidUser(
        _userController.text,
        _passController.text
    );

    if (isValid) {
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      _showError();
    }
  }

  void _showError() {
    showDialog(
      context: context,
      barrierDismissible: false, // Oblige à cliquer sur le bouton
      builder: (ctx) => AlertDialog(
        title: const Text("Erreur"),
        content: const Text("Identifiants incorrects (John / 1234)"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Réessayer"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Fond
          Positioned.fill(
            child: Image.asset('assets/background.jpg', fit: BoxFit.cover),
          ),
          Container(color: kBackgroundOverlay),

          // Menu
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(kPadding),
              child: MenuBubble(onSelected: (v) {}),
            ),
          ),

          // Formulaire
          Center(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Avatar
                  Container(
                    width: kAvatarWidth,
                    height: kAvatarHeight,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(kBorderRadius),
                      image: const DecorationImage(
                        image: AssetImage('assets/profile.jpg'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: kSpacingLarge),

                  // Input Username
                  _inputField(_userController, "Username", false),
                  const SizedBox(height: kSpacingMedium),

                  // Input Password
                  _inputField(_passController, "Password", true),
                  const SizedBox(height: kSpacingLarge),

                  // BOUTON (Vérifie bien qu'il appelle _onLoginPressed)
                  ElevatedButton(
                    onPressed: _onLoginPressed,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      minimumSize: const Size(kButtonWidth, kButtonHeight),
                    ),
                    child: const Text("LoginAAAAA"),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _inputField(TextEditingController controller, String hint, bool obscure) {
    return SizedBox(
      width: kInputWidth,
      child: TextField(
        controller: controller,
        obscureText: obscure,
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
        ),
      ),
    );
  }
}