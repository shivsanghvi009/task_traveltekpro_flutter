import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:task1/core/constants/app_colors.dart';
import 'package:task1/core/constants/image_assets.dart';

class HotelCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String location;
  final double rating;
  final bool showLoyaltyPoints;

  const HotelCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.location,
    required this.rating,
    this.showLoyaltyPoints = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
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
              height: 220,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 220,
                  width: double.infinity,
                  color: const Color(0xFFE5E7EB),
                  child: const Icon(
                    Icons.image,
                    size: 60,
                    color: Color(0xFF9CA3AF),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (showLoyaltyPoints)
                  Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    decoration: BoxDecoration(
                      color: AppColors.bgBlue,
                      borderRadius: BorderRadius.circular(5.0)
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6.0,vertical: 3),
                      child:  Text(
                        'Use Maximum Loyalty Points',
                        style: TextStyle(
                          color: AppColors.textBlue,
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                Text(
                  title,
                  style:  TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),

                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            location,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style:  TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w500
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(
                                Icons.star,
                                color: Color(0xFFFBBF24),
                                size: 18,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                rating.toString(),
                                style:  TextStyle(
                                  fontSize: 10.85,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 10),
                    if (showLoyaltyPoints)
                    Image.asset(
                      ImageAssets.loyaltyPointsStackedPng,
                      fit: BoxFit.contain,
                    ),
                  ],
                ),

              ],
            ),
          ),
        ],
      ),
    );
  }
}
class HotTrendingList extends StatelessWidget {
  const HotTrendingList({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children:  [
            HotelCard(
              imageUrl: 'https://images.unsplash.com/photo-1537996194471-e657df975ab4',
              title: 'Bali Seascape Beach Club-Rental',
              location: 'Candidasa, Indonesia',
              rating: 4.5,
            ),
            SizedBox(width: 16),
            HotelCard(
              imageUrl: 'https://images.unsplash.com/photo-1559827260-dc66d52bef19',
              title: 'Bali Seascape Beach Club-Rental',
              location: 'Candidasa, Indonesia',
              rating: 4.5,
            ),
            SizedBox(width: 16),
          ],
        ),
      ),
    );
  }
}