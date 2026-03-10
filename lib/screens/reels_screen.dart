import 'package:flutter/material.dart';
import '../widgets/video_post.dart';

class ReelsScreen extends StatelessWidget {
  ReelsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        scrollDirection: Axis.vertical,
        children: const [
          VideoPost(),
          VideoPost(),
          VideoPost(),
        ],
      ),
    );
  }
}