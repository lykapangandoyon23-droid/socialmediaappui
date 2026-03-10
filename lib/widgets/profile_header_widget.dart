import 'package:flutter/material.dart';

class ProfileHeaderWidget extends StatelessWidget {
  const ProfileHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),

      child: Row(
        children: [

          const CircleAvatar(
            radius: 40,
            backgroundImage:
            NetworkImage("https://picsum.photos/200"),
          ),

          const SizedBox(width: 20),

          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                Column(children: [Text("54"), Text("Posts")]),
                Column(children: [Text("500"), Text("Followers")]),
                Column(children: [Text("300"), Text("Following")]),
              ],
            ),
          )
        ],
      ),
    );
  }
}