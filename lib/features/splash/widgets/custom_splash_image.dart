
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomSplashImage extends StatelessWidget {
  final String imagePath;
  final Offset offset;
  final double width;
  final double height;
  final LinearGradient gradient;

  const CustomSplashImage({
    super.key,
    required this.imagePath,
    required this.offset,
    this.width = 168,
    this.height = 218,
    required this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: offset,
      child: Container(
        width: width.w,
        height: height.h,
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                imagePath,
                width: width.w,
                height: height.h,
                fit: BoxFit.cover,
              ),
            ),
            Container(
              width: width.w,
              height: height.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: gradient,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
