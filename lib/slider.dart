import 'package:chatbot/home.dart';
import 'package:flutter/material.dart';
import 'package:intro_slider/intro_slider.dart';

import '../anxietytask.dart';
import '../depressiontask.dart';

class slider extends StatefulWidget {
  const slider({Key? key}) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api
  _IntroSliderDemoState createState() => _IntroSliderDemoState();
}

class _IntroSliderDemoState extends State<slider> {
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
            MaterialPageRoute(builder: (context) => const Homepage()),
          );
        },
        onSkipPress: () {
          // Navigating to the next screen when skip is pressed
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const Homepage()),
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
        title: "Anxiety",
        description:
        'Anxiety involves excessive, persistent worry or fear that disrupts daily life.,'
            ' Seeking professional help if symptoms persist or significantly affect daily life. ',
        pathImage: "assets/aa.png",
        heightImage: 350,
        widthImage: 250,
        backgroundColor: Colors.purple,

        styleTitle: const TextStyle(
          color: Colors.white, // Changed title text color to white
          fontSize: 24.0,
          height: 2,
          fontWeight: FontWeight.bold,
        ),
        styleDescription: const TextStyle(
          color: Colors.white, // Changed description text color to white
          fontSize: 14.0,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
    slides.add(
      Slide(
        title: "Depression",
        description:
        "Depression includes persistent sadness or loss of interest affecting mood and behavior. "
            "Seeking professional support for accurate assessment and treatment options. ",

        pathImage: "assets/dd.png",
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
          fontSize: 14.0,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
    slides.add(
      Slide(
        title: "Schizophrenia",
        description:
        "Schizophrenia involves disruptions in thinking, perception, and behavior.Immediate consultation with a mental health professional for accurate diagnosis and appropriate treatment. ",
        pathImage: "assets/ss.png",
        heightImage: 350,
        widthImage: 250,
        backgroundColor: Colors.purple,

        styleTitle: const TextStyle(
          color: Colors.white, // Changed title text color to white
          fontSize: 24.0,
          height: 2,
          fontWeight: FontWeight.bold,
        ),
        styleDescription: const TextStyle(
          color: Colors.white, // Changed description text color to white
          fontSize: 14.0,
          fontWeight: FontWeight.bold,
        ),
      ),
    );

  }
}

