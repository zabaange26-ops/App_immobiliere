import 'package:flutter/material.dart';

class PublishScreen extends StatelessWidget {
  const PublishScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Publier un bien"),
        backgroundColor: const Color(0xFF1976D2),
      ),
      body: const Center(
        child: Text(
          "Écran de publication",
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}


