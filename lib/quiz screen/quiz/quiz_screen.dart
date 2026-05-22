import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_insa/controllers/question_controller.dart';

import 'components/body.dart';

class QuizScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    QuestionController controller = Get.put(QuestionController());
    
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          TextButton(onPressed: controller.nextQuestion, child: Text("Skip")),
        ],
      ),
      body: Body(key: Key('quiz_screen_body')), 
    );
  }
}
