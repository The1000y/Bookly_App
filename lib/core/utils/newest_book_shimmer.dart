import 'package:bookly_app/core/utils/app_shimmer.dart';
import 'package:bookly_app/core/utils/shimmer_box.dart';
import 'package:flutter/material.dart';

class NewestBookItemShimmer extends StatelessWidget {
  const NewestBookItemShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return AppShimmer(
      child: SizedBox(
        height: 120,
        child: Row(
          children: [
            // الغلاف
            const AspectRatio(
              aspectRatio: 2.5 / 4,
              child: ShimmerBox(radius: 8),
            ),
            const SizedBox(width: 24),
            // النصوص
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const ShimmerBox(
                    height: 18,
                    width: double.infinity,
                  ), // العنوان
                  const SizedBox(height: 8),
                  const ShimmerBox(height: 14, width: 120), // المؤلف
                  const SizedBox(height: 14),
                  Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        ShimmerBox(height: 16, width: 60), // السعر
                        ShimmerBox(height: 16, width: 70), // التقييم
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
