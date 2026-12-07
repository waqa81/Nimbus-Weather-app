
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class CityWeatherShimmer extends StatelessWidget {
  const CityWeatherShimmer({super.key});

  Widget shimmerBox({
    required double width,
    required double height,
    double radius = 8,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      period: const Duration(milliseconds: 1200),
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            // Weather Icon Placeholder
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: shimmerBox(
                width: 28,
                height: 28,
                radius: 6,
              ),
            ),

            const SizedBox(width: 14),

            // City Name and Country Placeholder
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  shimmerBox(
                    width: 110,
                    height: 16,
                  ),

                  const SizedBox(height: 8),

                  shimmerBox(
                    width: 150,
                    height: 12,
                  ),
                ],
              ),
            ),

            // Temperature Placeholder
            shimmerBox(
              width: 42,
              height: 24,
              radius: 6,
            ),
          ],
        ),
      ),
    );
  }
}
