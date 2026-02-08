import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class CruiseExperienceCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String startDate;
  final String duration;
  final String price;

  const CruiseExperienceCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.startDate,
    required this.duration,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 290,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.borderColor)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(12),
            ),
            child: Image.network(
              imageUrl,
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 150,
                  width: double.infinity,
                  color: const Color(0xFFE5E7EB),
                  child: const Icon(
                    Icons.image,
                    size: 50,
                    color: Color(0xFF9CA3AF),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style:  TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                    height: 1.3,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),

                const SizedBox(height: 8),

                // Start date row
                Row(
                  children: [
                     Icon(
                      Icons.access_time,
                      size: 15,
                      color: AppColors.yellow,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        "$startDate $duration",
                        style:  TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 4),

                const SizedBox(height: 10),

                // Price
                Text(
                  price,
                  style:  TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.priceTextColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Horizontal scrolling list
class LifeExperienceList extends StatelessWidget {
  const LifeExperienceList({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          //padding: const EdgeInsets.symmetric(horizontal: 16),
          //scrollDirection: Axis.horizontal,
          children: const [
            CruiseExperienceCard(
              imageUrl: 'https://images.unsplash.com/photo-1540202404-a2f29016b523',
              title: 'Mediterranean Cruise Experience',
              startDate: 'Starts 2nd Nov 2025',
              duration: '8 Days 7 Nights',
              price: '\$699',
            ),
            SizedBox(width: 16),
            CruiseExperienceCard(
              imageUrl: 'https://images.unsplash.com/photo-1540202404-a2f29016b523',
              title: 'Mediterranean Cruise Experience',
              startDate: 'Starts 2nd Nov 2025',
              duration: '8 Days 7 Nights',
              price: '\$699',
            ),
            SizedBox(width: 16),
            CruiseExperienceCard(
              imageUrl: 'https://images.unsplash.com/photo-1540202404-a2f29016b523',
              title: 'Mediterranean Cruise Experience',
              startDate: 'Starts 2nd Nov 2025',
              duration: '8 Days 7 Nights',
              price: '\$699',
            ),
          ],
        ),
      ),
    );
  }
}