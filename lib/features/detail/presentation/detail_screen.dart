import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  final String tag;
  const DetailScreen({super.key, required this.tag});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Stack(
            children: [
              Hero(
                tag: tag,
                child: Image.network(
                  'https://picsum.photos/400/300',
                  height: 350,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 50,
                left: 20,
                child: BackButton(color: Colors.white, onPressed: () => Navigator.pop(context)),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Modern Design Item", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                SizedBox(height: 12),
                Text(
                  "This is a description that matches your Figma text. Ensure spacing is exactly what is shown in the Inspect panel.",
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}