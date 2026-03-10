import 'package:flutter/material.dart';

class PostCard extends StatelessWidget {

  final String username;
  final String imageUrl;
  final String caption;

  const PostCard({
    super.key,
    required this.username,
    required this.imageUrl,
    required this.caption,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        ListTile(
          title: Text(username),
          trailing: const Icon(Icons.more_vert),
        ),

        Image.network(imageUrl),

        Row(
          children: const [
            IconButton(icon: Icon(Icons.favorite_border), onPressed: null),
            IconButton(icon: Icon(Icons.comment), onPressed: null),
            IconButton(icon: Icon(Icons.send), onPressed: null),
          ],
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text(caption),
        ),

        const SizedBox(height: 10),
      ],
    );
  }
}