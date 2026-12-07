import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../data/dummy_data.dart';
import '../widgets/custom_text.dart';
import '../widgets/profile_avatar.dart';

// Friends list built from the people in the notifications (no duplicates)
final List<String> friendNames =
    notifications.map((n) => n.name).toSet().toList();

class FriendsScreen extends StatelessWidget {
  const FriendsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: ListView.builder(
        itemCount: friendNames.length,
        itemBuilder: (context, index) {
          final name = friendNames[index];
          return ListTile(
            leading: ProfileAvatar(name: name, imageUrl: avatarOf(name), radius: 22),
            title: CustomText(
              text: name,
              fontSize: ScreenUtil().setSp(15),
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
            subtitle: CustomText(
              text: '${(index * 3) % 11 + 1} mutual friends',
              fontSize: ScreenUtil().setSp(12),
              color: Colors.grey,
            ),
            trailing: FilledButton(
              style: FilledButton.styleFrom(backgroundColor: APP_ACCENT),
              onPressed: () {},
              child: const Text('Message'),
            ),
          );
        },
      ),
    );
  }
}
