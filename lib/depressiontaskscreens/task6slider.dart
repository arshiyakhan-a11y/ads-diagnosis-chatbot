import 'package:chatbot/depressiontask.dart';
import 'package:flutter/material.dart';
import 'package:intro_slider/intro_slider.dart';

import '../anxietytask.dart';

// ignore: camel_case_types
class spendtime extends StatefulWidget {
  const spendtime({Key? key}) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api
  _IntroSliderDemoState createState() => _IntroSliderDemoState();
}

class _IntroSliderDemoState extends State<spendtime> {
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
        title: "1.Park",
        description:
        "Parks offer accessible green spaces with a variety of amenities such as walking paths, picnic areas, and playgrounds. They provide a tranquil environment with trees, flowers, and sometimes wildlife, offering a respite from urban life",
        pathImage: "assets/park.png",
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
        description:
        "Mild Depression: 30 minutes to 1 hour, a few times a week.\n"
            "Moderate Depression: 1-2 hours daily.\n"
            "Severe Depression: Several hours daily, possibly integrated into structured outdoor therapy programs. ",
        pathImage: "assets/park.png",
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
        title: "2.Mountains",
        description: "Mountainous regions offer breathtaking vistas, fresh air, and opportunities for physical activity such as hiking, rock climbing, or skiing. Being surrounded by towering peaks and expansive landscapes can evoke feelings of awe and insignificance, which can be grounding and perspective-shifting.",
        pathImage: "assets/mountain.png",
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
        description: "Mild Depression: Day trips or weekend visits.\n"
            "Moderate Depression: Weekend getaways or longer trips, aiming for at least 1-2 days.\n"
            "Severe Depression: Longer retreats or guided expeditions, several days to weeks, as part of intensive therapeutic interventions.",
        pathImage: "assets/mountain.png",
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
        title: "3.Forest",
        description:
        "Forests, with their dense vegetation, towering trees, and tranquil ambiance, provide a rich sensory experience. Forest bathing, or shinrin-yoku, is a practice that involves immersing oneself in the forest atmosphere, which has been shown to reduce stress and improve mood. ",
        pathImage: "assets/forest.png",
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
        description:
        "Mild Depression: 1-2 hours, a few times a week, engaging in activities like hiking or nature walks.\n"
            "Moderate Depression: Regular visits, such as weekly outings or weekend retreats, spending extended time immersed in the forest environment.\n"
            "Severe Depression: Integrated into intensive therapeutic programs, spending several hours daily or participating in forest therapy sessions.",
        pathImage: "assets/forest.png",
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
