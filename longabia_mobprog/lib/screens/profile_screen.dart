import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../data/dummy_data.dart';
import '../widgets/custom_text.dart';
import '../widgets/profile_avatar.dart';
import 'friends_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const String myName = 'Justine Longabia';

  @override
  Widget build(BuildContext context) {
    final int myPosts = posts.where((p) => p.userName == myName).length;
    return Container(
      color: Colors.white,
      width: double.infinity,
      padding: EdgeInsets.all(ScreenUtil().setSp(20)),
      child: Column(
        children: [
          const ProfileAvatar(
            name: myName,
            imagePath: 'assets/images/Full_image_of_Tung_Tung_Tung_Sahur.png',
            radius: 50,
          ),
          SizedBox(height: ScreenUtil().setHeight(10)),
          CustomFont(
            text: myName,
            fontSize: ScreenUtil().setSp(22),
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
          CustomFont(
            text: 'INF-247 · National University',
            fontSize: ScreenUtil().setSp(13),
            color: Colors.grey,
          ),
          SizedBox(height: ScreenUtil().setHeight(20)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _Stat(label: 'Posts', value: '$myPosts'),
              _Stat(label: 'Notifications', value: '${notifications.length}'),
              _Stat(label: 'Friends', value: '${friendNames.length}'),
            ],
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomFont(
          text: value,
          fontSize: ScreenUtil().setSp(20),
          color: APP_PRIMARY,
          fontWeight: FontWeight.bold,
        ),
        CustomFont(
          text: label,
          fontSize: ScreenUtil().setSp(12),
          color: Colors.grey,
        ),
      ],
    );
  }
}
