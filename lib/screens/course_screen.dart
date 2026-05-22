import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import '../widgets/describe_section.dart';
import '../widgets/video_section.dart';

class CourseScreen extends StatefulWidget {
  final String img;           
  final String courseTitle;   

  const CourseScreen(this.img, {Key? key, required this.courseTitle})
      : super(key: key);

  @override
  _CourseScreenState createState() => _CourseScreenState();
}

class _CourseScreenState extends State<CourseScreen> {
  bool isVideoPlaying = false;
  YoutubePlayerController? _youtubeController;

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
  }

  @override
  void dispose() {
    _youtubeController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          foregroundColor: Colors.black,
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          title: Text(
            widget.courseTitle, 
            style: const TextStyle(
              fontWeight: FontWeight.bold ,
              letterSpacing: 1,
            ),
          ),
          actions: const [
            Padding(
              padding: EdgeInsets.only(right: 10),
              child: Icon(
                Icons.shopping_cart,
                size: 28,
                color: Color(0xFF674AEF),
              ),
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: 10,
            horizontal: 20,
          ),
          child: ListView(
            children: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    isVideoPlaying = !isVideoPlaying;
                  });
                },
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height / 3,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: const Color(0xFFF5F3FF),
                  ),
                  child: isVideoPlaying
                      ? YoutubePlayer(
                          controller: _youtubeController!,
                          showVideoProgressIndicator: true,
                          onReady: () {
                            _youtubeController!.play();
                          },
                        )
                      : Image.asset(
                          "images/${widget.img}.png",
                          fit: BoxFit.cover,
                        ),
                ),
              ),
              const SizedBox(height: 15),
              Text(
                "${widget.courseTitle} Complete Course",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                "Buy now",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.black.withOpacity(0.5),
                ),
              ),
              const SizedBox(height: 15),
              Material(
                color: Colors.white,
                child: TabBar(
                  indicatorColor: const Color(0xFF674AEF),
                  indicatorWeight: 4,
                  unselectedLabelColor: Colors.black.withOpacity(0.5),
                  labelColor: Colors.black,
                  labelStyle: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                  tabs: const [
                    Tab(text: "Videos"),
                    Tab(text: "Description"),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.5,
                child: const TabBarView(
                  children: [
                    VideoSection(), // Display video list
                    DescriptionSection(), // Display course description
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
