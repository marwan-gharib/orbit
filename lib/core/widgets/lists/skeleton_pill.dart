import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_radius.dart';

/// Rounded placeholder for a badge or chip: [width] is scaled with the
/// screen, [height] is used as given (compute it from the text style it
/// stands in for, see `SkeletonText.lineHeight`).
class SkeletonPill extends StatelessWidget {
  const SkeletonPill({required this.width, required this.height, super.key});

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: AppRadius.borderFull,
    child: ShimmerBox(width: Responsive.width(width), height: height),
  );
}
