import 'package:flutter/material.dart';
import '../widgets/post_card.dart';
import '../widgets/stories_strip.dart';

class FeedScreen extends StatelessWidget {
  FeedScreen({super.key});

  final posts = [
    {
      "username": "lyka_pangandoyon",
      "image": "https://picsum.photos/500/400?1",
      "caption": "Beautiful sunset!"
    },
    {
      "username": "carl",
      "image": "https://picsum.photos/500/400?2",
      "caption": "Coffee time ☕"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("MySocial")),

      body: ListView(
        children: [

          const StoriesStrip(),

          ...posts.map((post) => PostCard(
            username: post["username"]!,
            imageUrl: post["image"]!,
            caption: post["caption"]!,
          )),
        ],
      ),
    );
  }
}