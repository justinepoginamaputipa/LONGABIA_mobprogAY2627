import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../data/dummy_data.dart';
import '../widgets/app_image.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/post_card.dart';
import '../widgets/custom_text.dart';
import '../widgets/profile_avatar.dart';

import '../constants.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Which tab is open: 0 = Posts, 1 = About, 2 = Photos
  int _selectedTab = 0;
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  // Cover photo: network or asset, with fallback (Enhancement 1)
                  const AppImage(
                    source: MY_COVER_PHOTO,
                    height: 200,
                    width: double.infinity,
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Profile picture with a white ring
                        Container(
                          padding: const EdgeInsets.all(3),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const ProfileAvatar(
                            name: MY_NAME,
                            imageUrl: MY_PROFILE_PHOTO,
                            radius: 50,
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(55)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: MY_NAME, // Enhancement 1
                      fontWeight: FontWeight.bold,
                      fontSize: ScreenUtil().setSp(20),
                      color: Colors.black,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(5)),
                    Row(
                      children: [
                        // Enhancement 2: custom follower / following counts
                        CustomText(
                          text: formatCount(myFollowers),
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: formatCount(myFollowing),
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(
                          buttonName: 'Follow',
                          onPressed: () {},
                          fontColor: APP_PRIMARY,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: 'Message',
                          onPressed: () {},
                          buttonType: 'outlined',
                          fontColor: APP_PRIMARY,
                          outlineColor: APP_PRIMARY,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: APP_DARK_PRIMARY,
                onTap: (index) => setState(() => _selectedTab = index),
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              // Only the open tab is built, and it is only as tall as its
              // content, so the page stops scrolling at the end of the tab.
              // (A TabBarView inside a scroll view needs a fixed height,
              // which left a lot of empty space under short tabs.)
              [_posts(), _about(), _photos()][_selectedTab],
            ],
          ),
        ),
      ),
    );
  }

  // Enhancement 3: the wall reuses PostCard (formerly NewsFeedCard)
  // and shows only the posts made by this user.
  Widget _posts() {
    final myPosts = posts.where((p) => p.userName == MY_NAME).toList();
    return Column(
      children: [
        for (final post in myPosts)
          PostCard(
            userName: post.userName,
            postContent: post.postContent,
            numOfLikes: post.numOfLikes,
            numOfComments: post.numOfComments,
            date: formatPostDate(post.date),
            imageUrl: post.imageUrl,
            profileImageUrl: avatarOf(post.userName),
          ),
      ],
    );
  }

  // Enhancement 4: About tab, reusing CustomInformation
  Widget _about() {
    Icon aboutIcon(IconData icon) =>
        Icon(icon, size: ScreenUtil().setSp(35), color: APP_PRIMARY);
    return Column(
      children: [
        const CustomInformation(
          name: 'Studies at',
          post: 'National University',
          description: 'BS Information Technology · INF-247',
          imageUrl: 'assets/images/nu_building.jpg',
        ),
        CustomInformation(
          name: 'Lives in',
          post: 'Quezon City, Manila',
          description: 'Philippines',
          icon: aboutIcon(Icons.home),
        ),
        CustomInformation(
          name: 'Builds',
          post: 'tropahan',
          description: 'A Flutter social app for Mobile Programming',
          icon: aboutIcon(Icons.phone_android),
        ),
        CustomInformation(
          name: 'Into',
          post: 'Coding, memes and coffee',
          description: 'Plays Valorant and Roblox',
          icon: aboutIcon(Icons.sports_esports),
        ),
        CustomInformation(
          name: 'Birthday',
          post: 'August 23, 2005',
          description: 'Birthday',
          icon: aboutIcon(Icons.cake),
        ),
        CustomInformation(
          name: 'Joined',
          post: 'tropahan',
          description: 'November 2026',
          icon: aboutIcon(Icons.calendar_month),
        ),
      ],
    );
  }

  // Enhancement 5: Photos tab using GridView
  Widget _photos() {
    return GridView.count(
      primary: false,
      shrinkWrap: true, // grid is only as tall as its photos
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(ScreenUtil().setSp(10)),
      crossAxisSpacing: 6,
      mainAxisSpacing: 6,
      crossAxisCount: 3,
      children: [
        for (final photo in myPhotos)
          GestureDetector(
            onTap: () => _openPhoto(photo),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: AppImage(source: photo),
            ),
          ),
      ],
    );
  }

  // Tap a photo to see it bigger
  void _openPhoto(String photo) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        clipBehavior: Clip.antiAlias,
        child: AppImage(source: photo, fit: BoxFit.contain),
      ),
    );
  }
}
