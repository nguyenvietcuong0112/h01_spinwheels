import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'dart:ui';

class InterstitialLoadingView extends StatelessWidget {
  const InterstitialLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Stack(
        children: [
          // Subtle Background Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF6B8EFF),
                  Color(0xFFAC8AFF),
                ],
              ),
            ),
          ),

          // Soft Blur Overlay
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
            child: Container(
              color: Colors.black.withOpacity(0.05),
            ),
          ),

          // Full Screen Shimmer
          Shimmer.fromColors(
            baseColor: Colors.white.withOpacity(0.1),
            highlightColor: Colors.white.withOpacity(0.25),
            period: const Duration(milliseconds: 1500),
            child: Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
