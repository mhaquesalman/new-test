import 'package:flutter/material.dart';

Gradient gradientBackground() => LinearGradient(
    begin: Alignment.bottomLeft,
    end: Alignment.topRight,
    stops: const [
      0.1,
      0.8,
    ],
    colors: [
      Color(0XFF2B7FFF),
      Color(0XFF7CB0FF)
    ]);

Gradient gradientBackground2() => LinearGradient(
    begin: Alignment.bottomLeft,
    end: Alignment.topRight,
    stops: const [
      0.1,
      0.7,
    ],
    colors: [
      Color(0XFF14532D).withValues(alpha: 0.0),
      Color(0XFF14532D),
    ]);