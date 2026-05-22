import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_insa/constants.dart';
import 'package:lms_insa/controllers/question_controller.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lms_insa/screens/home_screen.dart';
 

class ScoreScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    
    QuestionController _qnController = Get.find<QuestionController>();
    
    // Get the number of correct answers and total questions
    final correctAnswers = _qnController.numOfCorrectAns;
    final totalQuestions = _qnController.questions.length;

    // Calculate the passing threshold (half of the total questions)
    final passingScore = totalQuestions ~/ 2;  // Integer division to get half of total questions

    // If the user scored at least half of the questions, redirect to Register screen
    if (correctAnswers >= passingScore) {
      // Redirect to Register screen after a short delay
      Future.delayed(Duration(seconds: 2), () {
        Get.off(() => HomePage(user: 'user',));  // Using Get.off() to remove the current screen and navigate
      });
    } else {
      // Optionally, let them retry or show a message (you can add retry functionality here)
      Future.delayed(Duration(seconds: 2), () {
        Get.back();  // Go back to the quiz screen
      });
    }

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          SvgPicture.asset("assets/icons/bg.svg", fit: BoxFit.fill),
          Column(
            children: [
              Spacer(flex: 3),
              Text(
                "Score",
                style: Theme.of(context)
                    .textTheme
                    .displaySmall
                    ?.copyWith(color: kSecondaryColor),
              ),
              Spacer(),
              Text(
                "$correctAnswers/${totalQuestions * 1}",
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium
                    ?.copyWith(color: kSecondaryColor),
              ),
              Spacer(flex: 3),
            ],
          ),
        ],
      ),
    );
  }
}
