import 'package:flutter/material.dart';
import 'package:intro_slider/intro_slider.dart';

import '../anxietytask.dart';

// ignore: camel_case_types
class CBTSlider extends StatefulWidget {
  const CBTSlider({Key? key}) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api
  _IntroSliderDemoState createState() => _IntroSliderDemoState();
}

class _IntroSliderDemoState extends State<CBTSlider> {
  List<Slide> slides = [];
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IntroSlider(
        slides: slides,
        colorActiveDot: Colors.white,
        showNextBtn: true, // hide the next button
        showSkipBtn: true, // show the skip button
        skipButtonStyle: TextButton.styleFrom(
          foregroundColor: Colors.white, // change text color to white
        ),
        nextButtonStyle: TextButton.styleFrom(
          foregroundColor: Colors.white, // change text color to white
        ),
        doneButtonStyle: TextButton.styleFrom(
          foregroundColor: Colors.white, // change text color to white
        ),
        // change skip button color to white
        onDonePress: () {
          // Navigating to the next screen when done is pressed
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const Anxietytask()),
          );
        },
        onSkipPress: () {
          // Navigating to the next screen when skip is pressed
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const Anxietytask()),
          );
        },
        onTabChangeCompleted: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    const SizedBox(height: 2.0);
    slides.add(
      Slide(
        title: "CBT-Technique",
        description:
        "Cognitive-Behavioral Therapy (CBT) is a widely practiced and evidence-based form of psychotherapy that focuses on identifying and changing negative thought patterns and behaviors. Here's a breakdown of steps and recommendations for CBT:",

        pathImage: "assets/cbt.png",
        heightImage: 250,
        widthImage: 250,
        backgroundColor: Colors.purple,

        styleTitle: const TextStyle(
          color: Colors.white, // Changed title text color to white
          fontSize: 28.0,
          height: 2,
          fontWeight: FontWeight.bold,
        ),
        styleDescription: const TextStyle(
          color: Colors.white, // Changed description text color to white
          fontSize: 18.0,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
    slides.add(
      Slide(
        title: "CBT-Technique Step 1",
        description:"Identify Negative Thoughts\n"
            "Description: Pay attention to your thoughts, especially when you're feeling anxious. Notice any patterns of negative thinking, such as catastrophizing (assuming the worst will happen) or black-and-white thinking (seeing things as all good or all bad).",
        pathImage: "assets/cbt.png",
        heightImage: 300,
        widthImage: 300,
        backgroundColor: Colors.purple,
        styleTitle: const TextStyle(
          color: Colors.white, // Changed title text color to white
          fontSize: 24.0,
          fontWeight: FontWeight.bold,
        ),
        styleDescription: const TextStyle(
          color: Colors.white, // Changed description text color to white
          fontSize: 19.0,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
    slides.add(
      Slide(
        title: "CBT-Technique Step 2",
        description: "Challenge Negative Thoughts\n"
            "Description: Once you've identified negative thoughts, challenge their accuracy and validity. Ask yourself questions like:\n"
        "* Is there evidence to support this thought?\n"
       " * What's the likelihood of this feared outcome?\n"
        "* Am I jumping to conclusions?",
        pathImage: "assets/cbt.png",
        heightImage: 300,
        widthImage: 300,
        backgroundColor: Colors.purple,
        styleTitle: const TextStyle(
          color: Colors.white, // Changed title text color to white
          fontSize: 24.0,
          fontWeight: FontWeight.bold,
        ),
        styleDescription: const TextStyle(
          color: Colors.white, // Changed description text color to white
          fontSize: 19.0,
          fontWeight: FontWeight.bold,
        ),
      ),

    );
    slides.add(
      Slide(
        title: "CBT-Technique Step 3",
        description: "Replace Negative Thoughts with Rational Ones\n"
            "Description: Replace negative thoughts with more balanced and rational ones. For example:\n"
            "* Replace I can't handle this with I've handled similar situations before, and I can handle this one too.\n"
            "* Replace Everything is going to go wrong with While some things may not go as planned, I can handle whatever comes my way.",
        pathImage: "assets/cbt.png",
        heightImage: 300,
        widthImage: 300,
        backgroundColor: Colors.purple,
        styleTitle: const TextStyle(
          color: Colors.white, // Changed title text color to white
          fontSize: 24.0,
          fontWeight: FontWeight.bold,
        ),
        styleDescription: const TextStyle(
          color: Colors.white, // Changed description text color to white
          fontSize: 19.0,
          fontWeight: FontWeight.bold,
        ),
      ),
    );

    slides.add(
      Slide(
        title: "CBT-Technique Step 4",
        description: "Behavioral Strategies\n"
        "Description: Implement behavioral strategies to address anxiety-inducing situations. This might include exposure techniques (gradually facing feared situations), relaxation exercises, or problem-solving skills.",
        pathImage: "assets/cbt.png",
        heightImage: 300,
        widthImage: 300,
        backgroundColor: Colors.purple,
        styleTitle: const TextStyle(
          color: Colors.white, // Changed title text color to white
          fontSize: 24.0,
          fontWeight: FontWeight.bold,
        ),
        styleDescription: const TextStyle(
          color: Colors.white, // Changed description text color to white
          fontSize: 19.0,
          fontWeight: FontWeight.bold,
        ),
      ),
    );

    slides.add(
      Slide(
        title: "CBT-Technique Step 5",
        description: "Practice and Persistence\n"
            "Description: CBT is a skill-based therapy that requires practice and persistence. Consistently challenge negative thoughts and implement behavioral strategies, even when it feels uncomfortable or challenging.",
        pathImage: "assets/cbt.png",
        heightImage: 300,
        widthImage: 300,
        backgroundColor: Colors.purple,
        styleTitle: const TextStyle(
          color: Colors.white, // Changed title text color to white
          fontSize: 24.0,
          fontWeight: FontWeight.bold,
        ),
        styleDescription: const TextStyle(
          color: Colors.white, // Changed description text color to white
          fontSize: 19.0,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
    slides.add(
      Slide(
        title: "CBT-Technique",
        description: "* Mild Anxiety: Engage in CBT techniques for 20-30 minutes most days of the week.\n"
          "* Moderate Anxiety: Aim for 30-45 minute sessions most days of the week.\n"
      "* Severe Anxiety: Start with shorter sessions (10-20 minutes) and gradually increase duration and frequency as tolerated.",
        pathImage: "assets/cbt.png",
        heightImage: 300,
        widthImage: 300,
        backgroundColor: Colors.purple,
        styleTitle: const TextStyle(
          color: Colors.white, // Changed title text color to white
          fontSize: 24.0,
          fontWeight: FontWeight.bold,
        ),
        styleDescription: const TextStyle(
          color: Colors.white, // Changed description text color to white
          fontSize: 19.0,
          fontWeight: FontWeight.bold,
        ),
      ),
    );

  }
}
