import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class VideoSection extends StatefulWidget {
  const VideoSection({super.key});

  @override
  _VideoSectionState createState() => _VideoSectionState();
}

class _VideoSectionState extends State<VideoSection> {
  
  final List<Map<String, String>> videoList = [
    {
      'title': 'Introduction',
      'videoId': 'dQw4w9WgXcQ',
    },
    {
      'title': 'Install Dart in Windows',
      'videoId': '5qap5aO4i9A',
    },
    {
      'title': 'Install Git in Windows',
      'videoId': 'kt5F8k3-XO4',
    },
    {
      'title': 'Start Project',
      'videoId': 'vF1l80-BHAs',
    },
  ];

  YoutubePlayerController? _youtubeController;
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();
    
    _initializePlayer(videoList[0]['videoId']!);
  }


  void _initializePlayer(String videoId) {
                    
    if (_youtubeController != null) {
      _youtubeController!.dispose();
    }

    
    _youtubeController = YoutubePlayerController(
      initialVideoId: videoId,
      flags: const YoutubePlayerFlags(
        autoPlay: false,
        mute: false,
      ),
    );

    setState(() {
      _isPlaying = true;
    });
  }

  @override
  void dispose() {
    _youtubeController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListView.builder(
          itemCount: videoList.length,
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemBuilder: (context, index) {
            return ListTile(
              leading: Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(
                    image: NetworkImage(
                      'https://img.youtube.com/vi/${videoList[index]['videoId']}/0.jpg',                     ),
                    fit: BoxFit.cover,
                  ),
                ),
                child: const Icon(
                  Icons.play_circle_outline,
                  color: Colors.white,
                  size: 30, 
                ),
              ),
              title: Text(videoList[index]['title']!),
              subtitle: const Text("10min 45sec"),
              onTap: () {
                
                _initializePlayer(videoList[index]['videoId']!);
              },
            );
          },
        ),
        const SizedBox(height: 20),

        if (_youtubeController == null && !_isPlaying)
          const Center(child: Text('Error loading video.')),
      ],
    );
  }
}