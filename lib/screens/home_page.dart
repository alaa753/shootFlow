import 'package:flutter/material.dart';

import 'choose_type_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F1E8),

      appBar: AppBar(
        title: const Text("ShootFlow"),
        centerTitle: true,
        backgroundColor: const Color(0xFFF7F1E8),
        foregroundColor: const Color(0xFF49382D),
        elevation: 0,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              const Text(
                "Every Moment Has a Story.",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF49382D),
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                "Plan your perfect photography session "
                "with creative ideas and inspiration.",
                style: TextStyle(fontSize: 16, color: Color(0xFF8B6F55)),
              ),

              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF49382D),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(16),
                  ),

                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ChooseTypePage(),
                      ),
                    );
                  },

                  child: const Text("Start Planning"),
                ),
              ),

              const SizedBox(height: 35),

              const Text(
                "Explore Categories",
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF49382D),
                ),
              ),

              const SizedBox(height: 20),

              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 1.5,

                children: [
                  categoryCard("Weddings", "lib/data/images/wedding.jpg"),
                  categoryCard("Couples", "lib/data/images/couples.jpg"),
                  categoryCard("Graduation", "lib/data/images/graduation.jpg"),
                  categoryCard("Birthdays", "lib/data/images/birthday.jpg"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget categoryCard(String title, String imagePath) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(15),

      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(imagePath, fit: BoxFit.cover),

          Container(
            alignment: Alignment.bottomCenter,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
              ),
            ),

            child: Padding(
              padding: const EdgeInsets.all(12),

              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
