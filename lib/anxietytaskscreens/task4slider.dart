import 'package:flutter/material.dart';
import 'package:intro_slider/intro_slider.dart';

import '../anxietytask.dart';

// ignore: camel_case_types
class physicalSlider extends StatefulWidget {
  const physicalSlider({Key? key}) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api
  _IntroSliderDemoState createState() => _IntroSliderDemoState();
}

class _IntroSliderDemoState extends State<physicalSlider> {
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
        title: "Physical Exercise",
        description:
            "Walking\n"
       "Description: Walking is a simple, equipment-free exercise that can be done indoors or outdoors.\n Benefits for Anxiety: walking  boosts mood by releasing endorphins and promotes mindfulness, helping to alleviate anxious thoughts.",
        pathImage: "assets/ex.png",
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
        title: "Physical Exercise",
        description:"Walking\n"
            "- Mild Anxiety: 20-30 minutes most days of the week.\n"""
            "- Moderate Anxiety: 30-45 minutes most days of the week.\n"
            "- Severe Anxiety: Start with 15-20 minutes, gradually increase as tolerated.",
        pathImage: "assets/ex.png",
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
        title: "Physical Exercise",
        description: "Jogging\n"
        "Description: Jogging, a slower form of running, allows for longer durations and offers a more vigorous workout compared to walking.\n"
        "Anxiety Benefits: Similar to walking, jogging releases mood-improving endorphins. Its rhythmic motion also aids in distracting from anxious thoughts.",
        pathImage: "assets/exx.png",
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
        title: "Physical Exercise",
        description: "Jogging\n"
        "Not recommended for severe anxiety due to potential for increased anxiety during exercise.\n"
          "- Mild Anxiety: Start with short intervals (walk/jog) for 20-30 minutes, gradually increase jog duration as tolerated.\n"
    "- Moderate Anxiety: 30-45 minutes, focusing on a comfortable pace.",
        pathImage: "assets/exx.png",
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
        title: "Physical Exercise",
        description: "Yoga\n"
            "Description: Combining postures, breathing exercises, and meditation.dart, yoga promotes physical and mental well-being across various styles.\n"
        "Anxiety Benefits: Reduces stress hormones, induces relaxation, and combines movement and breathwork, with meditation.dart training the mind to be less reactive to anxious thoughts.",
        pathImage: "assets/exxx.png",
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
        title: "Physical Exercise",
        description: "Yoga\n"
            "-Mild Anxiety: 20-30 minutes, 2-3 times a week (focus on gentle, restorative styles).\n"
          "-Moderate Anxiety: 30-45 minutes, 3-4 times a week (explore a wider range of styles).\n"
     "-Severe Anxiety: Start with 15-20 minutes, 2-3 times a week (focus on gentle, restorative styles).",

    pathImage: "assets/exxx.png",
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
