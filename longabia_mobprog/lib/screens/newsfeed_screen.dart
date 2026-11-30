import 'package:flutter/material.dart';

import '../data/dummy_data.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // One card per item in the posts list
    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return NewsFeedCard(
          userName: post.userName,
          postContent: post.postContent,
          numOfLikes: post.numOfLikes,
          numOfComments: post.numOfComments,
          date: formatPostDate(post.date),
          imagePath: post.imagePath,
          profileImage: post.profileImage,
          hasPlaceholder: post.hasPlaceholder,
        );
      },
    );
  }
}
