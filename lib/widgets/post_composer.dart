import 'package:flutter/material.dart';

class PostComposer extends StatelessWidget {
  const PostComposer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
      child: Column(
        children: [
          Row(
            children: [
              const CircleAvatar(backgroundImage: AssetImage("assets/images/my_profile.jpg")),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "What's on your mind?",
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const Divider(height: 20, thickness: 0.5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _composerBtn(Icons.videocam, Colors.red, "Live"),
              const VerticalDivider(width: 1),
              _composerBtn(Icons.photo_library, Colors.green, "Photo"),
              const VerticalDivider(width: 1),
              _composerBtn(Icons.video_call, Colors.purple, "Room"),
            ],
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _composerBtn(IconData icon, Color color, String label) {
    return TextButton.icon(
      onPressed: () {},
      icon: Icon(icon, color: color, size: 20),
      label: Text(label, style: const TextStyle(color: Colors.black)),
    );
  }
}