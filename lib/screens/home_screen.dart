import 'package:flutter/material.dart';
import '../widgets/story_widget.dart';
import '../widgets/post_card.dart';
import '../widgets/post_composer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        // ⭐ THIS IS THE MISSING SECTION ⭐
        title: const Text(
          'Pastebook', // or 'Pastebook'
          style: TextStyle(
            color: Color(0xFF1877F2), // Exact Facebook Blue
            fontWeight: FontWeight.bold,
            fontSize: 30,
            letterSpacing: -1.2, // Makes it look like the FB logo
          ),
        ),
        centerTitle: false, // Ensures it stays on the left
        actions: [
          _circleActionBtn(Icons.add), // Create post icon
          _circleActionBtn(Icons.search),
          _circleActionBtn(Icons.messenger),
          const SizedBox(width: 10),
        ],
      ),
      body: ListView(
        children: const [
          PostComposer(),
          SizedBox(height: 10),
          StoryWidget(),
          SizedBox(height: 10),

          // POST 1: Video Post
          PostCard(
            username: "Travel World",
            userImage: "assets/images/user3.jpg",
            timeAgo: "10 mins",
            postText: "Amazing waterfall I found today! 🌊 #nature",
            postVideo: "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4",
            likes: 1200,
            comments: 45,
          ),

          // POST 2: Image Post
          PostCard(
            username: "Jane Smith",
            userImage: "assets/images/user2.jpg",
            timeAgo: "1 hr",
            postText: "Setup is finally complete. Coding time! 💻",
            postImage: "https://images.pexels.com/photos/1779487/pexels-photo-1779487.jpeg",
            likes: 89,
            comments: 12,
          ),

          // POST 3: Text Only Post
          PostCard(
            username: "Mark Zuckerberg",
            userImage: "assets/images/user5.jpg",
            timeAgo: "3 hrs",
            postText: "The future of the metaverse is looking bright.",
            likes: 5400,
            comments: 1200,
          ),

          SizedBox(height: 20),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // Helper for the circular buttons in the AppBar
  Widget _circleActionBtn(IconData icon) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        shape: BoxShape.circle,
      ),
      child: IconButton(
        icon: Icon(icon, color: Colors.black, size: 22),
        onPressed: () {},
      ),
    );
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: const Color(0xFF1877F2),
      unselectedItemColor: Colors.grey[600],
      showSelectedLabels: true,
      showUnselectedLabels: true,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.people_outline), label: "Friends"),
        BottomNavigationBarItem(icon: Icon(Icons.ondemand_video), label: "Watch"),
        BottomNavigationBarItem(icon: Icon(Icons.notifications_none), label: "Alerts"),
        BottomNavigationBarItem(icon: Icon(Icons.menu), label: "Menu"),
      ],
    );
  }
}