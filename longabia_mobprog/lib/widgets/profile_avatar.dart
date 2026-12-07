import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'app_image.dart';
import 'custom_text.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    required this.name,
    this.imageUrl,
    this.radius = 20,
    this.fit = BoxFit.cover,
  });

  final String name;
  final String? imageUrl; // asset path, network URL, or empty
  final double radius;
  final BoxFit fit; // contain = show the whole picture (good for logos)

  String get _initials {
    final parts = name.trim().split(' ').where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final double r = ScreenUtil().setSp(radius);
    // Fallback: the person's initials on a colored circle
    final Widget initials = Container(
      width: r * 2,
      height: r * 2,
      color: APP_LIGHT_PRIMARY,
      alignment: Alignment.center,
      child: CustomText(
        text: _initials,
        fontSize: r * 0.8,
        color: APP_DARK_PRIMARY,
        fontWeight: FontWeight.bold,
      ),
    );
    return ClipOval(
      child: Container(
        color: Colors.white,
        child: AppImage(
          source: imageUrl,
          width: r * 2,
          height: r * 2,
          fit: fit,
          fallback: initials,
        ),
      ),
    );
  }
}
