import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class TutorialPage extends StatefulWidget {
  const TutorialPage({super.key});

  @override
  _TutorialPageState createState() => _TutorialPageState();
}

class _TutorialPageState extends State<TutorialPage> {
  late YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();
    
    _controller = YoutubePlayerController(
      initialVideoId: YoutubePlayer.convertUrlToId('https://www.youtube.com/watch?v=D05ugfpcqH0')!,
      flags: const YoutubePlayerFlags(
        autoPlay: false,
        mute: false,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tutorial'),
      ),
      body: Column(
        children: [
          
          YoutubePlayer(
            controller: _controller,
            showVideoProgressIndicator: true,
            onReady: () {
              print('Video is ready');
            },
          ),
          const Padding(
            padding:  EdgeInsets.all(16.0),
            child: Text(
              'This is a simple tutorial on Flutter basics.',
              style: TextStyle(fontSize: 20),
              textAlign: TextAlign.center,
              
              
            ),
            
          ),
          const SizedBox(height: 30),
          
          
          
          const SizedBox(height: 30),
            ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/quiz');  
            },
            child: const Text(
              'Take Quiz',
              style: TextStyle(
            
                  
                fontWeight: FontWeight.bold,
              ),
            ),
            
          ),
        ],
      ),
    );
  }
}
