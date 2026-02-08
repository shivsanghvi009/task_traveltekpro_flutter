import 'package:flutter/material.dart';

class CategoryIconsRow extends StatelessWidget {
  const CategoryIconsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: const [
          CategoryItem(Icons.hotel, "Hotels", true),
          CategoryItem(Icons.flight, "Flights", false),
          CategoryItem(Icons.location_on, "Life Exp.", false),
          CategoryItem(Icons.directions_car, "Cars", false),
          CategoryItem(Icons.directions_boat, "Cruises", false),
        ],
      ),
    );
  }
}

class CategoryItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  const CategoryItem(this.icon, this.label, this.isSelected, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: isSelected ? Colors.red : Colors.grey, size: 24),
        Text(label, style: TextStyle(fontSize: 10, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
      ],
    );
  }
}