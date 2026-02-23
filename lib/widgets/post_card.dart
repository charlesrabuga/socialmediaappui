import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';


class PostCard extends StatelessWidget {
  final String username;
  final String userImage;
  final String timeAgo;
  final String postText;
  final String? postImage;
  final String? postVideo;
  final int likes;
  final int comments;

  const PostCard({
    super.key,
    required this.username,
    required this.userImage,
    required this.timeAgo,
    required this.postText,
    this.postImage,
    this.postVideo,
    this.likes = 0,
    this.comments = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          ListTile(
            leading: CircleAvatar(
                backgroundImage: userImage.startsWith('http')
                    ? NetworkImage(userImage)
                    : AssetImage(userImage) as ImageProvider
            ),
            title: Text(username, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text("$timeAgo • Public"),
            trailing: const Icon(Icons.more_horiz),
          ),

          // Post Text
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
            child: Text(postText),
          ),

          // MEDIA LOGIC
          if (postVideo != null)
            VideoPostPlayer(videoUrl: postVideo!) // This was likely causing the error
          else if (postImage != null)
            Image.network(
              postImage!,
              fit: BoxFit.cover,
              width: double.infinity,
              errorBuilder: (context, error, stackTrace) => const Icon(Icons.error),
            ),

          // Interactions Section
          _buildInteractionSection(),
        ],
      ),
    );
  }

  Widget _buildInteractionSection() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.thumb_up, size: 16, color: Colors.blue),
                  const SizedBox(width: 5),
                  Text("$likes"),
                ],
              ),
              Text("$comments Comments"),
            ],
          ),
        ),
        const Divider(height: 1),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            TextButton.icon(onPressed: () {}, icon: const Icon(Icons.thumb_up_outlined, size: 20), label: const Text("Like")),
            TextButton.icon(onPressed: () {}, icon: const Icon(Icons.mode_comment_outlined, size: 20), label: const Text("Comment")),
            TextButton.icon(onPressed: () {}, icon: const Icon(Icons.share_outlined, size: 20), label: const Text("Share")),
          ],
        )
      ],
    );
  }
}


class VideoPostPlayer extends StatefulWidget {
  final String videoUrl;
  const VideoPostPlayer({super.key, required this.videoUrl});

  @override
  State<VideoPostPlayer> createState() => _VideoPostPlayerState();
}

class _VideoPostPlayerState extends State<VideoPostPlayer> {
  late VideoPlayerController _controller;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    // Use networkUrl for newer versions of video_player
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl))
      ..initialize().then((_) {
        setState(() {
          _isInitialized = true;
        });
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isInitialized) {
      return Container(
        height: 250,
        color: Colors.black12,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    return GestureDetector(
      onTap: () {
        setState(() {
          _controller.value.isPlaying ? _controller.pause() : _controller.play();
        });
      },
      child: AspectRatio(
        aspectRatio: _controller.value.aspectRatio,
        child: Stack(
          alignment: Alignment.center,
          children: [
            VideoPlayer(_controller),
            if (!_controller.value.isPlaying)
              const CircleAvatar(
                radius: 30,
                backgroundColor: Colors.black45,
                child: Icon(Icons.play_arrow, color: Colors.white, size: 40),
              ),
          ],
        ),
      ),
    );
  }
}