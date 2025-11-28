// Import Flutter UI framework
import 'package:flutter/material.dart';

// Import zoomable image viewer
import 'package:photo_view/photo_view.dart';

// Create a screen that shows a zoomable image
class ViewerScreen extends StatelessWidget {

  // Receive the image file path
  final String imagePath;

  // Constructor (imagePath is required)
  const ViewerScreen({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {

    // Main screen structure
    return Scaffold(

      // Top app bar
      appBar: AppBar(
        title: const Text('Viewer'), // Title text
        backgroundColor: Colors.black, // Black app bar
      ),

      backgroundColor: Colors.black, // Black page background

      // Center all content
      body: Center(

        // Smooth hero animation from previous screen
        child: Hero(
          tag: imagePath, // Must match tag from image grid

          // Zoomable and pannable image
          child: PhotoView(
            imageProvider: AssetImage(imagePath), // Load image from assets
            minScale: PhotoViewComputedScale.contained, // Fit image on screen
            maxScale: PhotoViewComputedScale.covered * 2.5, // Allow zoom in
            backgroundDecoration: const BoxDecoration(color: Colors.black), // Black behind image
          ),
        ),
      ),
    );
  }
}
