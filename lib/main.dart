import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:lms_insa/quiz%20screen/quiz/quiz_screen.dart';
import 'package:lms_insa/screens/welcome_screen.dart';
import 'package:lms_insa/screens/home_screen.dart';
import 'package:lms_insa/tutorial_page.dart';
import 'package:lms_insa/widgets/video_section.dart';
import 'package:lms_insa/screens/add_course_dashboard.dart';

void main() async {
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
      ),
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => WelcomeScreen()),
        GetPage(name: '/home', page: () => HomePage(user: 'Guest')), 
        GetPage(name: '/tutorial', page: () => const TutorialPage()),
        GetPage(name: '/quiz', page: () => QuizScreen()),
        GetPage(name: '/video', page: () => const VideoSection()),
        GetPage(
          name: '/dash',
          page: () => AddCourseDashboard(
            onCourseAdded: (courseData) {
              print('Course added: ${courseData['courseName']}');
            },
          ),
        ),
      ],
    );
  }
}
