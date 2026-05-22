import 'package:flutter/material.dart';
import 'package:lms_insa/tutorial_page.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  _WelcomeScreenState createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            PageView(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              children: [
                buildOnboardingPage(
                  context,
                  "images/icon.png",
                  "መማር ሁሉም ነገር ነው።",
                  "መማር በየቦታው ባለቤቱን የሚከተል ውድ ሀብት ነው።",
                  backgroundColor: Colors.green, 
                ),
                buildOnboardingPage(
                  context,
                  "images/instructor.png",
                  "አንተን እንረዳለን።",
                  "በዚህ መንገድ ላይ እንዲሁ እንረዳለን።",
                  backgroundColor: Colors.yellow, 
                ),
                buildOnboardingPage(
                  context,
                  "images/course.png",
                  "በነጻ ይጀምሩ",
                  "አሁን ሁሉ ነገር ነበር!",
                  showButton: true,
                  buttonText: "በነጻ ይጀምሩ",
                  backgroundColor: Colors.red.withOpacity(1), 
                  onButtonPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const TutorialPage()),
                    );
                  },
                ),
              ],
            ),
            Positioned(
              bottom: 20,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  3,
                  (index) => buildDot(index, context),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (_currentPage > 0)
            FloatingActionButton(
              onPressed: () {
                if (_currentPage > 0) {
                  _pageController.animateToPage(
                    _currentPage - 1,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                }
              },
              child: const Icon(Icons.arrow_back),
            ),
          if (_currentPage < 2)
            FloatingActionButton(
              onPressed: () {
                if (_currentPage < 2) {
                  _pageController.animateToPage(
                    _currentPage + 1,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                }
              },
              child: const Icon(Icons.arrow_forward),
            ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget buildOnboardingPage(
    BuildContext context,
    String imagePath,
    String title,
    String description, {
    bool showButton = false,
    String buttonText = 'Next',
    VoidCallback? onButtonPressed,
    Color backgroundColor = const Color(0xFF674AEF), 
  }) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Container(
      width: width,
      height: height,
      child: Stack(
        children: [
          Container(
            width: width,
            height: height / 1.6,
            decoration: BoxDecoration(
              color: backgroundColor, 
              borderRadius: const BorderRadius.only(
                bottomRight: Radius.circular(0),
              ),
            ),
            child: Center(
              child: Image.asset(
                imagePath,
                scale: 0.8,
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: width,
              height: height / 2.666,
              decoration: BoxDecoration(
                color: backgroundColor, 
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: width,
              height: height / 2.666,
              padding: const EdgeInsets.only(top: 40, bottom: 30),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(0),
                ),
              ),
              child: Column(
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1,
                      wordSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Text(
                      description,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 17,
                        color: Colors.black.withOpacity(0.6),
                      ),
                    ),
                  ),
                  if (showButton) ...[
                    const SizedBox(height: 60),
                    Material(
                      color: const Color(0xFFFC7F7F),
                      borderRadius: BorderRadius.circular(10),
                      child: InkWell(
                        onTap: onButtonPressed,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: 15,
                            horizontal: 80,
                          ),
                          child: Text(
                            buttonText,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildDot(int index, BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      margin: const EdgeInsets.symmetric(horizontal: 5),
      height: 10,
    width: _currentPage == index ? 20 : 10,  
      decoration: BoxDecoration(
        color: _currentPage == index ? Colors.blue : Colors.grey,
        borderRadius: BorderRadius.circular(5),
      ),
    );
  }
}
