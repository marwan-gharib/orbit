import 'package:flutter/material.dart';

/// One tappable section of an HR tab. [route] is the screen it opens.
class HrSection {
  const HrSection({
    required this.icon,
    required this.title,
    required this.description,
    required this.accent,
    required this.onAccent,
    required this.route,
  });

  final IconData icon;
  final String title;
  final String description;

  /// Tint behind the icon, and the icon colour on top of it.
  final Color accent;
  final Color onAccent;
  final String route;
}
