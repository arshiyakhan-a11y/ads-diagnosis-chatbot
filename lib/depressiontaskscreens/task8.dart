import 'package:chatbot/depressiontask.dart';
import 'package:flutter/material.dart';
import 'package:intro_slider/intro_slider.dart';

import '../anxietytask.dart';

// ignore: camel_case_types
class CBTS extends StatefulWidget {
  const CBTS({Key? key}) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api
  _IntroSliderDemoState createState() => _IntroSliderDemoState();
}

class _IntroSliderDemoState extends State<CBTS> {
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
            MaterialPageRoute(builder: (context) => const Depressiontask()),
          );
        },
        onSkipPress: () {
          // Navigating to the next screen when skip is pressed
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const Depressiontask()),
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
        title: "1.Thought Monitoring\n"
        " and Challenging:",
        description:
        "Goal: Identify and challenge negative thinking patterns.\n"
        "Instructions:\n"
        " Keep a track of your thoughts throughout the day, especially when you're feeling down.\n"
        " Write down the situation, the negative thought, and the emotions it triggers.\n"
      " Ask yourself questions to challenge the negativity:\n"
      " Is this thought completely true? Is there evidence to support it?\n"
      " What's a more balanced or realistic way of looking at this situation?\n"
      " Replace the negative thought with a more positive and realistic one.",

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
        title: "Time Period",
        description:"Mild Depression: Engage in thought monitoring and challenging exercises for 15-30 minutes daily, focusing on specific situations or triggers that evoke negative thoughts.\n"
        "Moderate Depression: Increase the frequency and duration of thought monitoring and challenging sessions to 30-60 minutes daily, targeting a wider range of cognitive distortions.\n"
    "Severe Depression: Incorporate thought monitoring and challenging exercises into daily self-care routines, spending 60 minutes or more on structured cognitive restructuring activities.",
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
        title: "2. Behavioral Activation",
        description: "Goal: Increase engagement in activities you used to enjoy or that promote well-being.\n"
            "Instructions:\n"
            " Make a list of activities you used to enjoy or that bring you a sense of accomplishment.\n"
      " Schedule these activities into your daily or weekly routine, even if you don't feel like doing them initially.\n"
      " Track your mood before and after engaging in these activities. Notice any positive shifts.",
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
        title: "Time Period",
        description: "Time period\n"
        "Mild Depression: Begin by scheduling and engaging in at least one enjoyable activity per day, aiming for 30 minutes to 1 hour of active participation.\n"
      "Moderate Depression: Increase the frequency and variety of planned activities, scheduling multiple enjoyable tasks throughout the day and allocating 1-2 hours for each activity.\n"
      "Severe Depression: Implement a structured behavioral activation plan with the support of a therapist, dedicating several hours each day to meaningful activities.",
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
        title: "3.Downward Arrow Technique",
        description: "Goal: Identify the root cause of negative thoughts and develop coping mechanisms.\n"
            "Instructions\n"
       "  Start with a negative thought you're experiencing.\n"
      " Ask yourself 'Why is this thought bothering me?' Write down the answer.\n"
      " Repeat this question, drilling down deeper into the reasons behind the thought. ",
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
        title: "Time period.",
        description: "Mild Depression: spending 15-30 minutes.\n"
        "Moderate Depression: Dedicating 30-60 minutes to exploring core beliefs and their origins.\n"
        "Severe Depression: Use the downward arrow technique as part of intensive therapy sessions, allocating extended time (60 minutes or more) to uncovering and challenging deeply ingrained negative beliefs.",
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
