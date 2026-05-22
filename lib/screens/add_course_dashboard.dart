 import 'package:flutter/material.dart';

class AddCourseDashboard extends StatefulWidget {
  final Function(Map<String, dynamic>) onCourseAdded;

  AddCourseDashboard({required this.onCourseAdded});

  @override
  _AddCourseDashboardState createState() => _AddCourseDashboardState();
}

class _AddCourseDashboardState extends State<AddCourseDashboard> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _videoCountController = TextEditingController();
  final TextEditingController _imgController = TextEditingController();

  // Function to handle form submission
  void _submitCourse() {
    String title = _titleController.text;
    String videoCount = _videoCountController.text;
    String img = _imgController.text;

    if (title.isNotEmpty && videoCount.isNotEmpty && img.isNotEmpty) {
      Map<String, dynamic> newCourse = {
        'title': title,
        'videoCount': videoCount,
        'img': img,
      };
      
      widget.onCourseAdded(newCourse);  // Call onCourseAdded from HomePage
      Navigator.pop(context);  // Navigate back to HomePage
    } else {
      // Show error if fields are empty
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Please fill all fields'),
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add New Course'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _titleController,
              decoration: InputDecoration(labelText: 'Course Title'),
            ),
            TextField(
              controller: _videoCountController,
              decoration: InputDecoration(labelText: 'Video Count'),
            ),
            TextField(
              controller: _imgController,
              decoration: InputDecoration(labelText: 'Image URL or Path'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _submitCourse,
              child: Text('Add Course'),
            ),
          ],
        ),
      ),
    );
  }
}
