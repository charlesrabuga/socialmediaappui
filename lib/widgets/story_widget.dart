import 'package:flutter/material.dart';

class StoryWidget extends StatelessWidget {
  const StoryWidget({super.key});

  final List<Map<String, dynamic>> stories = const [
    {
      "name": "John Doe",
      "userImage": "assets/images/img1.jpg",
      "storyImage": "assets/images/img1.jpg",
    },
    {
      "name": "Jane Smith",
      "userImage": "assets/images/img2.jpg",
      "storyImage": "assets/images/img2.jpg",
    },
    {
      "name": "Mark Wilson",
      "userImage": "assets/images/img3.jpg",
      "storyImage": "assets/images/img3.jpg",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200, // Increased height for FB cards
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        itemCount: stories.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return _buildAddStory();
          }
          final story = stories[index - 1];
          return _buildStoryItem(
            name: story["name"],
            userImage: story["userImage"],
            storyImage: story["storyImage"],
          );
        },
      ),
    );
  }

  // ⭐ Facebook Style "Create Story" Card
  Widget _buildAddStory() {
    return Container(
      width: 110,
      margin: const EdgeInsets.only(right: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        children: [
          Expanded(
            flex: 3,
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
              child: Image.asset(
                "assets/images/img4.jpeg", // Your Profile Pic
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Stack(
              alignment: Alignment.topCenter,
              clipBehavior: Clip.none,
              children: [
                const Center(
                  child: Text(
                    "Create\nStory",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ),
                Positioned(
                  top: -15,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3),
                    ),
                    child: const Icon(Icons.add, color: Colors.white, size: 20),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ⭐ Facebook Style User Story Card
  Widget _buildStoryItem({
    required String name,
    required String userImage,
    required String storyImage,
  }) {
    return Container(
      width: 110,
      margin: const EdgeInsets.only(right: 8),
      child: Stack(
        children: [
          // Background Story Image
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.asset(
              storyImage,
              height: double.infinity,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          // Dark Gradient Overlay (to make name readable)
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.3),
                  Colors.transparent,
                  Colors.transparent,
                  Colors.black.withOpacity(0.6),
                ],
              ),
            ),
          ),

          // User Profile Image in Top Left
          Positioned(
            top: 8,
            left: 8,
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: const BoxDecoration(
                color: Colors.blue, // FB blue border for unread stories
                shape: BoxShape.circle,
              ),
              child: CircleAvatar(
                radius: 16,
                backgroundImage: AssetImage(userImage),
              ),
            ),
          ),

          // User Name at the bottom
          Positioned(
            bottom: 8,
            left: 8,
            right: 8,
            child: Text(
              name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
                shadows: [Shadow(blurRadius: 2, color: Colors.black)],
              ),
            ),
          ),
        ],
      ),
    );
  }
}