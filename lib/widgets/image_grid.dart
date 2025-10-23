import 'package:flutter/material.dart';

class ImageGrid extends StatefulWidget {
  final Function(List<String>) onSelectionChanged;

  const ImageGrid({super.key, required this.onSelectionChanged});

  @override
  State<ImageGrid> createState() => _ImageGridState();
}

class _ImageGridState extends State<ImageGrid> {
  List<String> selectedImages = [];
  final List<String> imagePaths = [
    'assets/images/beach.jpg',
    'assets/images/mountain.jpg',
    'assets/images/music.jpg',
    'assets/images/movies.jpg',
    'assets/images/meditation.jpg',
    'assets/images/reading.jpg',
    'assets/images/friends.jpg',
    'assets/images/cooking.jpg',
    'assets/images/gardening.jpg',
    'assets/images/pets.jpg',
    'assets/images/art.jpg',
    'assets/images/sleep.jpg'
  ];

  void toggleSelection(String imagePath) {
    setState(() {
      if (selectedImages.contains(imagePath)) {
        selectedImages.remove(imagePath);
      } else {
        selectedImages.add(imagePath);
      }
      widget.onSelectionChanged(selectedImages);
    });
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10.0,
        mainAxisSpacing: 10.0,
      ),
      itemCount: imagePaths.length,
      itemBuilder: (context, index) {
        final imagePath = imagePaths[index];
        final isSelected = selectedImages.contains(imagePath);

        return GestureDetector(
          onTap: () => toggleSelection(imagePath),
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: isSelected ? Colors.blue : Colors.grey,
                width: isSelected ? 3.0 : 1.0,
              ),
              borderRadius: BorderRadius.circular(8.0),
              boxShadow: isSelected ? [BoxShadow(color: Colors.blue.withOpacity(0.5), blurRadius: 8)] : null,
            ),
            child: Image.asset(imagePath, fit: BoxFit.cover),
          ),
        );
      },
    );
  }
}