import 'package:flutter/material.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});
  final Color primaryBlue = Color(0xFF1976D2);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              SizedBox(height: 40),

              Text(
                "Inscription",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: primaryBlue,
                ),
              ),

              SizedBox(height: 40),

              buildTextField("Nom"),
              SizedBox(height: 20),

              buildTextField("Prenoms"),
              SizedBox(height: 20),

              buildTextField("Numéro tel & whatsapp",
                  keyboardType: TextInputType.phone),
              SizedBox(height: 20),

              buildTextField("Mot de passe", obscure: true),
              SizedBox(height: 20),

              buildTextField("Confirmer mot de passe", obscure: true),

              SizedBox(height: 40),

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
                    // TODO: inscription backend
                  },
                  child: Text(
                    "Inscription",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),

              SizedBox(height: 20),

              Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    "Connexion",
                    style: TextStyle(
                      color: primaryBlue,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTextField(String label,
      {bool obscure = false, TextInputType keyboardType = TextInputType.text}) {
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