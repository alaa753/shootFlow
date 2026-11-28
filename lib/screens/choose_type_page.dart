import 'package:flutter/material.dart';

import 'photography_ideas_page.dart';

class ChooseTypePage extends StatelessWidget {
  const ChooseTypePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F1E8),
      appBar: AppBar(
        title: const Text("Choose Your Style"),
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
              const Text(
                "What are we capturing today?",
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF49382D),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Choose an occasion to discover creative photography ideas.",
                style: TextStyle(fontSize: 15, color: Color(0xFF8B6F55)),
              ),
              const SizedBox(height: 25),

              eventCard(
                context,
                "Weddings",
                "Capture the beauty of love.",
                "lib/data/images/wedding.jpg",
              ),

              eventCard(
                context,
                "Birthdays",
                "Make every celebration memorable.",
                "lib/data/images/birthday.jpg",
              ),

              eventCard(
                context,
                "Graduation",
                "Celebrate every achievement.",
                "lib/data/images/graduation.jpg",
              ),

              eventCard(
                context,
                "Couples",
                "Turn special moments into memories.",
                "lib/data/images/couples.jpg",
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget eventCard(
    BuildContext context,
    String title,
    String description,
    String imagePath,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PhotographyIdeasPage(eventName: title),
          ),
        );
      },
      child: Container(
        height: 150,
        margin: const EdgeInsets.only(bottom: 18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          image: DecorationImage(
            image: AssetImage(imagePath),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [Colors.black.withOpacity(0.75), Colors.transparent],
            ),
          ),
          padding: const EdgeInsets.all(20),
          alignment: Alignment.centerLeft,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                description,
                style: const TextStyle(color: Colors.white, fontSize: 13),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
