import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:shimmer/shimmer.dart';

class SkeletonLoaderWidget extends StatelessWidget {
  final double width;
  final double height;
  final BorderRadius? borderRadius;

  const SkeletonLoaderWidget({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: borderRadius ?? BorderRadius.circular(8),
        ),
      ),
    );
  }
}

/// Скелетон для списка
class ListSkeletonLoader extends StatelessWidget {
  final int itemCount;
  final double itemHeight;
  final EdgeInsets? padding;

  const ListSkeletonLoader({
    super.key,
    this.itemCount = 5,
    this.itemHeight = 80,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: padding ?? const EdgeInsets.all(16),
      itemCount: itemCount,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            children: [
              SkeletonLoaderWidget(
                width: 60,
                height: 60,
                borderRadius: BorderRadius.circular(30),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SkeletonLoaderWidget(
                      width: double.infinity,
                      height: 16,
                    ),
                    const SizedBox(height: 8),
                    SkeletonLoaderWidget(
                      width: 200,
                      height: 12,
                    ),
                  ],
                ),
              ),
            ],
          )
              .animate()
              .fadeIn(delay: (index * 50).ms, duration: 300.ms)
              .slideX(begin: 0.1, end: 0),
        );
      },
    );
  }
}

/// Скелетон для карточки
class CardSkeletonLoader extends StatelessWidget {
  final double? height;

  const CardSkeletonLoader({
    super.key,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SkeletonLoaderWidget(
              width: double.infinity,
              height: 20,
            ),
            const SizedBox(height: 12),
            SkeletonLoaderWidget(
              width: double.infinity,
              height: height ?? 100,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                SkeletonLoaderWidget(
                  width: 80,
                  height: 24,
                ),
                const Spacer(),
                SkeletonLoaderWidget(
                  width: 60,
                  height: 24,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

