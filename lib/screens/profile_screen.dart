import 'package:flutter/material.dart';
import '../widgets/profile_header_widget.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  final images =
  List.generate(15, (index) => "https://picsum.photos/300/300?$index");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),

      body: Column(
        children: [

          const ProfileHeaderWidget(),

          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
              ),
              itemCount: images.length,
              itemBuilder: (context, index) {
                return Image.network(images[index], fit: BoxFit.cover);
              },
            ),
          )
        ],
      ),
    );
  }
}