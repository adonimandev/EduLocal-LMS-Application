  import 'package:flutter/material.dart';
  import 'add_course_dashboard.dart';
  import 'course_screen.dart';

  class  HomePage extends StatefulWidget {
    final String user;

    const HomePage({Key? key, required this.user}) : super(key: key);

    @override
    _HomePageState createState() => _HomePageState();
  }

  class _HomePageState extends State<HomePage> {
    final List<Map<String, dynamic>> courses = [
      {'title': 'Dart', 'videoCount': '10 videos', 'img': 'dart'},
      {'title': 'Nodejs', 'videoCount': '12 videos', 'img': 'nodejs'},
      {'title': 'MongoDB', 'videoCount': '8 videos', 'img': 'mongodb'},
      {'title': 'Express', 'videoCount': '9 videos', 'img': 'express'},
      {'title': 'Nextjs', 'videoCount': '15 videos', 'img': 'nextjs'},
      {'title': 'Rust', 'videoCount': '7 videos', 'img': 'rust'}
    ];

    List<Map<String, dynamic>> filteredCourses = [];
    final TextEditingController searchController = TextEditingController();

    @override
    void initState() {
      super.initState();
      filteredCourses = courses;
    }

    void _filterCourses(String query) {
      setState(() {
        if (query.isEmpty) {
          filteredCourses = courses;
        } else {
          filteredCourses = courses
              .where((course) =>
                  course['title'].toLowerCase().contains(query.toLowerCase()))
              .toList();
        }
      });
    }

    void navigateToAddCourse() {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => AddCourseDashboard(
            onCourseAdded: _addCourse,
          ),
        ),
      );
    }

    void _addCourse(Map<String, dynamic> course) {
      setState(() {
        courses.add(course);
        filteredCourses = courses;
      });
    }

    void _handleCourseSelection(Map<String, dynamic> course) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => CourseScreen(
            course['img'],
            courseTitle: course['title'],
          ),
        ),
      );
    }

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        body: ListView(
          children: [
            Container(
              padding: const EdgeInsets.all(15),
              decoration: const BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: navigateToAddCourse,
                        child: const Icon(Icons.add, size: 30, color: Colors.white),
                      ),
                      IconButton(
                        icon: const Icon(Icons.exit_to_app, size: 30, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.only(left: 3, bottom: 15),
                    child: Text(
                      "Welcome, ${widget.user}",
                      style: const TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1,
                        wordSpacing: 2,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  TextField(
                    controller: searchController,
                    onChanged: _filterCourses,
                    decoration: InputDecoration(
                      hintText: "Search courses...",
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(15),
              child: filteredCourses.isEmpty
                  ? const Center(
                      child: Text(
                        "No match",
                        style: TextStyle(fontSize: 18, color: Colors.grey),
                      ),
                    )
                  : GridView.builder(
                      itemCount: filteredCourses.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.8,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                      ),
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () => _handleCourseSelection(filteredCourses[index]),
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: const Color(0xFFF5F3FF),
                            ),
                            child: Column(
                              children: [
                                const Icon(Icons.book, size: 50, color: Colors.blue),
                                const SizedBox(height: 10), 
                                Text(
                                  filteredCourses[index]['title'],
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black.withOpacity(0.6),
                                  ),
                                ),
                                Text(
                                  filteredCourses[index]['videoCount'],
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.black.withOpacity(0.6),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      );
    }
  }
