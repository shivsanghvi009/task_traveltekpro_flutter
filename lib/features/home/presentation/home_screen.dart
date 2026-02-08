import 'package:flutter/material.dart';
import 'package:task1/core/constants/app_colors.dart';
import 'package:task1/core/constants/image_assets.dart';
import 'package:task1/features/home/components/e_sim_banner.dart';

import '../components/custom_bottom_nav_bar.dart';
import '../components/flash_deals_section.dart';
import '../components/header_section.dart';
import '../components/hot_trending_list.dart';
import '../components/life_experience_list.dart';
import '../components/recent_search_list.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const HeaderSection(),
            const SizedBox(height: 16),
            _buildSectionHeader("Recent Search"),
            const SizedBox(height: 12),
            const RecentSearchList(),
            const SizedBox(height: 24),
            _buildSectionHeader(
              "Hot & Trending",
              subtitle: "We bring exclusive offers for The Club members daily.",
            ),
            const SizedBox(height: 12),
            const HotTrendingList(),
            const SizedBox(height: 24),
            _buildSectionHeader(
              "Life Experience®",
              subtitle: "Discover the magic of a Life Experience.",
            ),
            const SizedBox(height: 12),
            const LifeExperienceList(),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.primary)
                ),
                child: Center(child: Padding(
                  padding: const EdgeInsets. symmetric(vertical: 8.0),
                  child: Text("Explore more",style: TextStyle(color: AppColors.primary, fontSize: 13, fontWeight: FontWeight.w600),),
                )),
              ),
            ),
            const SizedBox(height: 24),
            const FlashDealsSection(),
            const SizedBox(height: 24),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: AppColors.textBlue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 5),
                child: Row(
                  children: [
                    // Icon/Image section
                    Image.asset(ImageAssets.visaCard),

                    const SizedBox(width: 16),

                    // Text section
                     Expanded(
                      child: Text(
                        'Apply for your Travel visa today',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),

                    // Button
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.textBlue,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                        elevation: 0,
                      ),
                      child:  Text(
                        'Get Started',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            ESIMBanner(),
            const SizedBox(height: 40),
          ],
        ),
      ),
      bottomNavigationBar: const CustomBottomNavBar(),
      floatingActionButton: const CustomFAB(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildSectionHeader(String title, {String? subtitle}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style:  TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
              letterSpacing: -0.3,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(
              subtitle,
              style:  TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ],
      ),
    );
  }
}