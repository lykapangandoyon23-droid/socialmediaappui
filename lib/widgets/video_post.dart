import 'package:flutter/material.dart';

class VideoPost extends StatelessWidget {
  const VideoPost({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [

        Container(
          color: Colors.black,
          child: const Center(
            child: Icon(
              Icons.play_circle,
              size: 100,
              color: Colors.white,
            ),
          ),
        ),

        Positioned(
          bottom: 20,
          left: 10,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text("@creator", style: TextStyle(fontSize: 18)),
              Text("Cool reel video 🔥"),
            ],
          ),
        )
      ],
    );
  }
}