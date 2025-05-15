import 'package:chatbot/depressiontask.dart';
import 'package:flutter/material.dart';
import 'package:intro_slider/intro_slider.dart';

import '../anxietytask.dart';

// ignore: camel_case_types
class uplifting extends StatefulWidget {
  const uplifting({Key? key}) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api
  _IntroSliderDemoState createState() => _IntroSliderDemoState();
}

class _IntroSliderDemoState extends State<uplifting> {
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
        title: "1. Reading",
        description:
        "Engaging in reading can transport you to different worlds, offering an escape from negative thoughts. Whether it's fiction, self-help, or any other genre, reading can provide comfort and inspiration.\n"
      "Time period:Aim for at least 20-30 minutes per day, gradually increasing as you feel more able to focus.",
        pathImage: "assets/Reading.png",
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
        title: "2.Watching Movies",
        description:
            "Watching movies or TV shows can be a comforting distraction, allowing you to immerse yourself in storytelling. Choose uplifting or light-hearted content to boost your mood. \n"
      "Time period:Limit screen time to about 1-2 hours per day, ensuring it doesn't become a sole coping mechanism.",
        pathImage: "assets/watching.png",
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
        title: "3.Writing",
        description:
        "Expressing your thoughts and feelings through writing can be therapeutic. Whether it's journaling, poetry, or creative writing, it allows you to process emotions and gain clarity."
       "Time period:Dedicate at least 15-20 minutes per day to writing, increasing as you feel more motivated.",
        pathImage: "assets/Writing.png",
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
        title: "4.Drawing/Painting",
        description:
          "Engaging in artistic activities like drawing or painting can be a form of self-expression and a way to channel emotions creatively. You don't need to be an expert artist; simply letting your creativity flow can be beneficial.\n"
       "Time period: Set aside time for drawing or painting sessions, starting with 15-30 minutes and extending as you feel more inspired.",
        pathImage: "assets/paint.png",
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
