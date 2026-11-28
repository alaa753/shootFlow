import 'package:flutter/material.dart';

class PhotographyIdeasPage extends StatelessWidget {
  final String eventName;

  const PhotographyIdeasPage({super.key, required this.eventName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F1E8),

      appBar: AppBar(
        title: Text(eventName),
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
              Text(
                "$eventName Photography",
                style: const TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF49382D),
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Explore beautiful moments and get inspired.",
                style: TextStyle(fontSize: 15, color: Color(0xFF8B6F55)),
              ),

              const SizedBox(height: 25),

              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  getEventImage(),
                  width: double.infinity,
                  height: 420,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                "Photography Inspiration",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF49382D),
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Discover creative ways to capture your special moments.",
                style: TextStyle(fontSize: 15, color: Color(0xFF8B6F55)),
              ),

              const SizedBox(height: 25),

              const Text(
                "Photography Tips",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF49382D),
                ),
              ),

              const SizedBox(height: 15),

              ...getPhotographyTips().map(
                (tip) => Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD8C3A5).withOpacity(0.35),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.camera_alt_outlined,
                        color: Color(0xFF49382D),
                        size: 22,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          tip,
                          style: const TextStyle(
                            fontSize: 15,
                            color: Color(0xFF49382D),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                "Explore Gallery",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF49382D),
                ),
              ),

              const SizedBox(height: 15),

              GridView.builder(
                itemCount: getGalleryImages().length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.85,
                ),
                itemBuilder: (context, index) {
                  return galleryImage(getGalleryImages()[index], context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  String getEventImage() {
    switch (eventName) {
      case "Weddings":
        return "lib/data/images/wedding.jpg";

      case "Birthdays":
        return "lib/data/images/birthday.jpg";

      case "Graduation":
        return "lib/data/images/graduation.jpg";

      case "Couples":
        return "lib/data/images/couples.jpg";

      default:
        return "lib/data/images/wedding.jpg";
    }
  }

  List<String> getPhotographyTips() {
    switch (eventName) {
      case "Weddings":
        return [
          "Capture emotional moments between the couple.",
          "Use natural lighting for beautiful photos.",
          "Take photos of wedding decorations and details.",
          "Try different camera angles.",
        ];

      case "Birthdays":
        return [
          "Capture the birthday cake and decorations.",
          "Take candid photos of guests.",
          "Focus on happy moments and expressions.",
          "Capture group photos with family and friends.",
        ];

      case "Graduation":
        return [
          "Capture the graduation cap and gown.",
          "Take photos while holding the diploma.",
          "Use the graduation venue as a background.",
          "Capture moments with friends and family.",
        ];

      case "Couples":
        return [
          "Capture natural moments between the couple.",
          "Try romantic outdoor locations.",
          "Use soft natural lighting.",
          "Experiment with different poses.",
        ];

      default:
        return [];
    }
  }

  Widget galleryImage(String imagePath, BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => FullImagePage(imagePath: imagePath),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.brown.withOpacity(0.12),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Image.asset(imagePath, fit: BoxFit.cover),
        ),
      ),
    );
  }

  List<String> getGalleryImages() {
    switch (eventName) {
      case "Weddings":
        return [
          "lib/data/images/wedding.jpg",
          "lib/data/images/wedding2.jpg",
          "lib/data/images/wedding3.jpg",
          "lib/data/images/wedding4.jpg",
        ];

      case "Birthdays":
        return [
          "lib/data/images/birthday.jpg",
          "lib/data/images/birthday2.jpg",
          "lib/data/images/birthday3.jpg",
          "lib/data/images/birthday4.jpg",
        ];

      case "Graduation":
        return [
          "lib/data/images/graduation.jpg",
          "lib/data/images/graduation2.jpg",
          "lib/data/images/graduation3.jpg",
          "lib/data/images/graduation4.jpg",
        ];

      case "Couples":
        return [
          "lib/data/images/couples.jpg",
          "lib/data/images/couples2.jpg",
          "lib/data/images/couples3.jpg",
          "lib/data/images/couples4.jpg",
        ];

      default:
        return [];
    }
  }
}

class FullImagePage extends StatelessWidget {
  final String imagePath;

  const FullImagePage({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: InteractiveViewer(
          child: Image.asset(imagePath, fit: BoxFit.contain),
        ),
      ),
    );
  }
}
