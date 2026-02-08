import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class FlashDealsSection extends StatelessWidget {
  const FlashDealsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF2D2D2D),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 30,),
           Text(
            'Flash Deals',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.white,
            ),
          ),
          const SizedBox(height: 8),
           Text(
            'Every day, we bring you 3 world-class\nunbeatable hotel offers!',
            style: TextStyle(
              fontSize: 12,
              color: AppColors.white,
              fontWeight: FontWeight.w500
            ),
          ),
          const SizedBox(height: 20),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(

              children: [
                _buildFlashDealCard(
                  imageUrl: 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b',
                  dealPeriod: 'Deals from 07/09/2025 to 07/31/2025',
                  hotelName: 'Millennium Plaza Downtown Hotel, Dubai',
                  location: 'Dubai, United Arab Emirates',
                  rating: 4.5,
                ),
                const SizedBox(width: 16),
                _buildFlashDealCard(
                  imageUrl: 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b',
                  dealPeriod: 'Deals from 07/09/2025 to 07/31/2025',
                  hotelName: 'Millennium Plaza Downtown Hotel, Dubai',
                  location: 'Dubai, United Arab Emirates',
                  rating: 4.5,
                ),
                const SizedBox(width: 16),
                _buildFlashDealCard(
                  imageUrl: 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b',
                  dealPeriod: 'Deals from 07/09/2025 to 07/31/2025',
                  hotelName: 'Millennium Plaza Downtown Hotel, Dubai',
                  location: 'Dubai, United Arab Emirates',
                  rating: 4.5,
                ),
              ],
            ),
          ),
          SizedBox(height: 30,),
        ],

      ),
    );
  }

  Widget _buildFlashDealCard({
    required String imageUrl,
    required String dealPeriod,
    required String hotelName,
    required String location,
    required double rating,
  }) {
    return SizedBox(
      width: 240,

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius:  BorderRadius.circular(
                  12,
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
                      color: const Color(0xFF3D3D3D),
                      child: const Icon(
                        Icons.image,
                        size: 60,
                        color: Colors.white24,
                      ),
                    );
                  },
                ),
              ),
              Positioned(
                bottom: 12,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    5,
                        (index) => Container(
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      width: index == 0 ? 8 : 6,
                      height: index == 0 ? 8 : 6,
                      decoration: BoxDecoration(
                        color: index == 0
                            ? Colors.white
                            : Colors.white.withOpacity(0.4),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 10,),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(
                 3
                ),
                decoration: BoxDecoration(
                  color: AppColors.textBlue.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  dealPeriod,
                  style:  TextStyle(
                    fontSize: 10.45,
                    fontWeight: FontWeight.w600,
                    color: AppColors.white,
                  ),
                ),
              ),

              const SizedBox(height: 12),
              Text(
                hotelName,
                style:  TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.white,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),

              const SizedBox(height: 8),
              Text(
                location,
                style:  TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.white,
                ),
              ),

              const SizedBox(height: 8),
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
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              Container(
                height: 40,
                decoration: BoxDecoration(
                  gradient:  LinearGradient(
                    colors: [
                      AppColors.secondaryPrimary,
                      AppColors.primary,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    padding: const EdgeInsets.symmetric(vertical: 7),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  child:  Padding(
                    padding: const EdgeInsets.symmetric(horizontal:15.0,),
                    child: Text(
                      'Book Now!',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}