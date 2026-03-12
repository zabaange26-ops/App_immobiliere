import 'package:flutter/material.dart';
import 'publish_screen.dart';
import 'package:mobile_app/screens/publish_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF1976D2),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const PublishScreen()),
          );
        },
        child: const Icon(Icons.add, size: 32),
      ),

      floatingActionButtonLocation:
          FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: _buildBottomBar(),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              const SizedBox(height: 10),
              _buildHeader(),
              const SizedBox(height: 20),
              _buildSwitchButtons(),
              const SizedBox(height: 20),
              _buildSearchBar(),
              const SizedBox(height: 20),

              /// GRID SCROLLABLE
              Expanded(
                child: Container(
                  color: Colors.white,
                  child: _buildPropertyGrid(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// HEADER
  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Image.asset(
              "assets/assets.icons/home.png",
              height: 40,
            ),
            const SizedBox(width: 10),
            const Text(
              "R-Estate",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1976D2),
              ),
            ),
          ],
        ),
        Image.asset(
          "assets/assets.icons/favoris.png",
          height: 26,
        )
      ],
    );
  }

  /// SWITCH BUTTONS
  Widget _buildSwitchButtons() {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF1976D2),
              borderRadius: BorderRadius.circular(25),
            ),
            child: const Center(
              child: Text(
                "Location",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              border: Border.all(color: Colors.grey),
            ),
            child: const Center(
              child: Text("Vente"),
            ),
          ),
        ),
      ],
    );
  }

  /// SEARCH BAR
  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: const TextField(
        decoration: InputDecoration(
          icon: Icon(Icons.search),
          hintText: "Recherche...",
          border: InputBorder.none,
          suffixIcon: Icon(Icons.tune),
        ),
      ),
    );
  }

  /// GRID
  Widget _buildPropertyGrid() {
    return GridView.count(
      padding: const EdgeInsets.only(top: 10),
      crossAxisCount: 2,
      mainAxisSpacing: 15,
      crossAxisSpacing: 15,
      childAspectRatio: 0.75,
      children: const [
        PropertyCard(
          image: "assets/assets.images/1.jpg",
          price: "450.000 Fcfa",
          title: "Appartement meublé",
          location: "Cocody, Vallon",
          status: "En cours",
        ),
        PropertyCard(
          image: "assets/assets.images/2.jpg",
          price: "320.000 Fcfa",
          title: "Appartement meublé",
          location: "Cocody, Vallon",
          status: "Déjà pris",
        ),
      ],
    );
  }

  /// FOOTER
  Widget _buildBottomBar() {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      child: SizedBox(
        height: 65,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _navIcon("assets/assets.icons/home.png", "Menu"),
            _navIcon("assets/assets.icons/favoris.png", "Favoris"),
            const SizedBox(width: 40),
            _navIcon("assets/assets.icons/reserves.png", "Réserves"),
            _navIcon("assets/assets.icons/profil.png", "Profil"),
          ],
        ),
      ),
    );
  }

  Widget _navIcon(String icon, String label) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(icon, height: 24),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 12))
      ],
    );
  }
}

class PropertyCard extends StatelessWidget {
  final String image;
  final String price;
  final String title;
  final String location;
  final String status;

  const PropertyCard({
    super.key,
    required this.image,
    required this.price,
    required this.title,
    required this.location,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    Color textColor = status == "Déjà pris" ? Colors.red : Colors.green;
    Color bgColor = status == "Déjà pris"
        ? Colors.red.withOpacity(0.15)
        : Colors.green.withOpacity(0.15);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(20)),
                  child: Image.asset(
                    image,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),

                /// BADGE
                Positioned(
                  bottom: 10,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: bgColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      status,
                      style: TextStyle(
                        color: textColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  price,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 15),
                ),
                const SizedBox(height: 4),
                Text(title),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.location_on,
                        size: 14, color: Colors.blue),
                    const SizedBox(width: 4),
                    Text(location, style: const TextStyle(fontSize: 12)),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}