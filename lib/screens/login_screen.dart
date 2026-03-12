import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Color primaryBlue = const Color(0xFF1976D2);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              // 🔹 Image en haut
              SizedBox(
                width: double.infinity,
                height: 230,
                child: Image.asset(
                  'assets/assets.images/image5.jpg', // ⚠️ Mets ton vrai nom ici
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 20),

              // 🔹 Logo
              Image.asset(
                'assets/assets.logo/logo.png', // ⚠️ Mets ton vrai nom ici
                width: 90,
              ),

              const SizedBox(height: 20),

              const Text(
                "Connexion",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [

                    // Numéro
                    buildTextField(
                      "Numéro Tel",
                      keyboardType: TextInputType.phone,
                    ),

                    const SizedBox(height: 20),

                    // Mot de passe
                    buildTextField(
                      "Mot de passe",
                      obscure: true,
                    ),

                    const SizedBox(height: 35),

                    // 🔹 Bouton Connexion
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryBlue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        onPressed: () {
                        Navigator.pushReplacementNamed(context, '/home');
                          // TODO: connexion backend Django
                        },
                        child: const Text(
                          "Connexion",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    

                    const SizedBox(height: 20),

                    // 🔹 Lien inscription
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, '/register');
                      },
                      child: Text(
                        "Pas de compte ? S'inscrire",
                        style: TextStyle(
                          color: primaryBlue,
                          fontSize: 16,
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTextField(
    String label, {
    bool obscure = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      obscureText: obscure,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }
}