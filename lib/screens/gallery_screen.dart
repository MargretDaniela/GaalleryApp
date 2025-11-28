// Import Flutter UI package
import 'package:flutter/material.dart';

// Import the viewer screen for opening full images
import 'viewer_screen.dart';

// A screen that shows a grid of images
class GalleryScreen extends StatelessWidget {

  // Constructor
  const GalleryScreen({super.key});

  // A list of image file paths stored in assets
  final List<String> images = const [
    'images/ted1.jpg',
    'images/ted2.jpg',
    'images/ted3.jpg',
    'images/ted4.jpg'
  ];

  @override
  Widget build(BuildContext context) {

    // Main screen layout
    return Scaffold(

      // Top app bar
      appBar: AppBar(
        title: const Text('Gallery App'), // Title text
        centerTitle: true, // Center the title
      ),

      // Page body with padding
      body: Padding(
        padding: const EdgeInsets.all(8.0), // Space around the grid

        // GridView to display images
        child: GridView.builder(
          itemCount: images.length, // Number of images to show

          // Grid layout settings
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,        // 2 columns
            crossAxisSpacing: 8,      // Space between columns
            mainAxisSpacing: 8,       // Space between rows
            childAspectRatio: 3 / 2,  // Image shape ratio
          ),

          // Builds each grid item
          itemBuilder: (context, index) {
            final path = images[index]; // Get current image path

            // Make the image clickable
            return GestureDetector(
              onTap: () {
                // Navigate to full-screen viewer
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ViewerScreen(imagePath: path),
                  ),
                );
              },

              // Smooth animation when opening image
              child: Hero(
                tag: path, // Same tag for matched animation

                // Clip image corners
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12), // Rounded corners

                  // Load the image from assets
                  child: Image.asset(
                    path,
                    fit: BoxFit.cover, // Cover the entire area
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
