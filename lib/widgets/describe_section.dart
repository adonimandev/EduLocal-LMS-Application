import 'package:flutter/material.dart';

class DescriptionSection extends StatelessWidget {
  const DescriptionSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Column(
        children:  [
          Text(
            "In Ethiopia, the adoption of a Learning Management System (LMS) presents a transformative "
            "opportunity for the education sector. An Ethiopian LMS is designed to address the unique "
            "educational needs of the country, providing a digital platform that facilitates online learning, course "
            "management, and student engagement. With a rapidly growing demand for accessible education, an "
            "LMS tailored to Ethiopia can bridge the gap between students and quality education, regardless of "
            "their geographical location.",
            style: TextStyle(
              fontSize: 16,
              color: Colors.black.withOpacity(0.7),
            ),
            textAlign: TextAlign.justify,
          ),
          const SizedBox(height: 20),
          const Row(
            children: [
               Text("course length", style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w500,
              ),
              ),
             
              Icon(
                Icons.timer,
                color: Color(0xFF674AEF),
              ),
              SizedBox(width: 5),
              Text("1 hour", style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Row(
            children: [
              
               Text("rating", style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w500,
              ),
              ),
              SizedBox(width: 5),
              Icon(
                Icons.star,
                color: Colors.yellow,
              ),
              SizedBox(width: 5),
              Text("5", style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
