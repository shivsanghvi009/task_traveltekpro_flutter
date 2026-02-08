import 'package:flutter/material.dart';
import 'package:task1/core/constants/app_colors.dart';
import 'package:task1/core/constants/image_assets.dart';

class ESIMBanner extends StatelessWidget {
  const ESIMBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFD1FAE5),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30.0),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   Text(
                    'GET YOUR',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.greenText,
                    ),
                  ),
                   Text(
                    'eSIM',
                    style: TextStyle(
                      fontSize: 43,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                      letterSpacing: 0.5,
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(width: 16),
            Padding(
              padding: const EdgeInsets.only(top: 20.0),
              child: Image.asset(ImageAssets.mobileImage),
            )
          ],
        ),
      ),
    );
  }
}