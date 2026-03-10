import 'package:flutter/material.dart';

class StoriesStrip extends StatelessWidget {
  const StoriesStrip({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 10,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 30,
                  backgroundImage:
                  NetworkImage("https://picsum.photos/200"),
                ),
                Text("User$index")
              ],
            ),
          );
        },
      ),
    );
  }
}