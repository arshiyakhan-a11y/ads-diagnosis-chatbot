import 'package:chatbot/anxietytaskscreens/Gratitudejounaling.dart';
import 'package:chatbot/depressiontask.dart';
import 'package:flutter/material.dart';
import 'package:intro_slider/intro_slider.dart';
import '../anxietytask.dart';
// ignore: camel_case_types
class gratiSlider extends StatefulWidget {
  const gratiSlider({Key? key}) : super(key: key);
  @override
  // ignore: library_private_types_in_public_api
  _IntroSliderDemoState createState() => _IntroSliderDemoState();
}

class _IntroSliderDemoState extends State<gratiSlider> {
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
            MaterialPageRoute(builder: (context) => GratitudeJournaling()),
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
        title: "Gratitude Journaling",
        description:"Gratitude journaling is important for depression because it shifts focus from negativity to positivity, promotes mindfulness and present moment awareness, encourages perspective-taking and cognitive restructuring, and cultivates resilience and coping skills.",
        pathImage: "assets/grat.png",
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
        title: "Gratitude Journaling",
        description:"Description\n"
        "* Take a few moments to reflect on the things you are grateful for in your life.\n"
        "* Write down three things you are grateful for each day, no matter how big or small. They could be simple things like a good cup of coffee, a supportive friend, or a beautiful sunset.\n"
        "* As you write, focus on the positive feelings associated with each item on your list. Allow yourself to experience gratitude deeply.",

        pathImage: "assets/grat.png",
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


  }
}
