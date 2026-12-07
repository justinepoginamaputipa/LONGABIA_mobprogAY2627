import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';
import 'profile_avatar.dart';

// Reusable row: picture/icon on the left, three lines of text on the right.
// Used by the notification list and by the About tab of the profile.
class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.time = '',
    this.imageUrl, // asset path or network URL; empty = initials fallback
    this.icon, // shown instead of a picture when given
    this.imageFit = BoxFit.cover,
  });

  final String name;
  final String post;
  final String description;
  final String time;
  final String? imageUrl;
  final Widget? icon;
  final BoxFit imageFit;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          icon != null
              ? SizedBox(
                  width: ScreenUtil().setSp(50),
                  height: ScreenUtil().setSp(50),
                  child: Center(child: icon),
                )
              : ProfileAvatar(
                  name: name,
                  imageUrl: imageUrl,
                  radius: 25,
                  fit: imageFit,
                ),
          SizedBox(width: ScreenUtil().setWidth(10)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(16),
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: post,
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                ),
                if (time.isNotEmpty)
                  CustomText(
                    text: time,
                    fontSize: ScreenUtil().setSp(11),
                    color: Colors.grey,
                  ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}
