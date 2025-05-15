import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class VideoPlayerScreen extends StatefulWidget {
  final String videoId;

  VideoPlayerScreen({required this.videoId});

  @override
  _VideoPlayerScreenState createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late YoutubePlayerController _controller;
  late String videoTitle;
  late String videoDescription;
  bool showDescription = false;

  @override
  void initState() {
    super.initState();

    _controller = YoutubePlayerController(
      initialVideoId: widget.videoId,
      flags: YoutubePlayerFlags(
        autoPlay: true,
        mute: false,
      ),
    );

    // Fetch video details for title and description (Optional API call or dummy data for now)
    videoTitle = "Motivational Video Title";
    videoDescription =
    "This is a motivational video to inspire you to be your best self. It contains powerful messages to push you beyond your limits. Tap below to read more.";
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildTitle() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
      child: Text(
        videoTitle,
        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildToggleDescription() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: GestureDetector(
        onTap: () {
          setState(() {
            showDescription = !showDescription;
          });
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              showDescription ? Icons.expand_less : Icons.expand_more,
              color: Colors.purple[500]!,
            ),
            SizedBox(width: 4),
            Text(
              showDescription ? "Hide Description" : "Show Description",
              style: TextStyle(color: Colors.purple[500]!, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDescription() {
    return showDescription
        ? Padding(
      padding: const EdgeInsets.all(16.0),
      child: Text(
        videoDescription,
        style: TextStyle(fontSize: 16, color: Colors.grey[700]),
        textAlign: TextAlign.justify,
      ),
    )
        : SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text("Motivational Video"),
        backgroundColor: Colors.purple[500]!,
      ),
      body: YoutubePlayerBuilder(
        player: YoutubePlayer(
          controller: _controller,
          showVideoProgressIndicator: true,
          progressColors: ProgressBarColors(
            playedColor: Colors.purple[500]!,
            handleColor: Colors.purple[500]!,
          ),
        ),
        builder: (context, player) {
          return SingleChildScrollView(
            child: Column(
              children: [
                player,
                _buildTitle(),
                _buildToggleDescription(),
                _buildDescription(),
                SizedBox(height: 20),
              ],
            ),
          );
        },
      ),
    );
  }
}
