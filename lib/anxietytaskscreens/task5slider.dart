import 'package:flutter/material.dart';
import 'package:intro_slider/intro_slider.dart';

import '../anxietytask.dart';

// ignore: camel_case_types
class deepSlider extends StatefulWidget {
  const deepSlider({Key? key}) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api
  _IntroSliderDemoState createState() => _IntroSliderDemoState();
}

class _IntroSliderDemoState extends State<deepSlider> {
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
        title: "Deep Breathing",
        description:
        "Step 1\n"
            "Description:Slowly take a deep breath in, filling your lungs with air.",
        pathImage: "assets/ber.png",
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
        title: "Deep Breathing",
        description:"Step 2\n"
            "Description: As you inhale, feel your abdomen expand outwards. Imagine your belly inflating like a balloon.",
        pathImage: "assets/ber.png",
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
        title: "Deep Breathing",
        description: "Step 3\n"
           "Description: Exhale and contract your abdomen inwards. You can purse your lips as if you’re about to whistle or blow out a candle to slow down the exhale.",
        pathImage: "assets/ber.png",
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
        title: "Deep Breathing",
        description: "-Mild Anxiety: Practice deep breathing for 5-10 minutes, 2-3 times a day.\n"
          "-Moderate Anxiety: Aim for 10-15 minute sessions, 3-4 times a day.\n"
      "-Severe Anxiety: Practice deep breathing for shorter periods (3-5 minutes) more frequently throughout the day, especially when feeling anxious.",
        pathImage: "assets/ber.png",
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
