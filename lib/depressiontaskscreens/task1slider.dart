import 'package:flutter/material.dart';
import 'package:intro_slider/intro_slider.dart';

import '../anxietytask.dart';
import '../depressiontask.dart';

class physicalexercise extends StatefulWidget {
  const physicalexercise({Key? key}) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api
  _IntroSliderDemoState createState() => _IntroSliderDemoState();
}

class _IntroSliderDemoState extends State<physicalexercise> {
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
        title: "1.Aerobic",
        description:"Description \n"
        "Aerobic exercises are any physical activities that raise your heart rate and make you breathe harder.Aerobic exercise helps release endorphins, which are natural mood lifters, and it also reduces stresshormones like cortisol. Engaging in regular aerobic exercise can improve overall mood, decrease feelings depression and enhance overall well-being",
        pathImage: "assets/ta1.png",
        heightImage: 350,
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
        title: "Recommended Time Period:",
        description:
        "Mild Depression:Aim for 20 to 30 minutes of aerobic exercise 3-5 times per week. This can be broken down into shorter sessions if needed, such as two 15-minute sessions.\n"
      "Moderate Depression: Aim for 30 to 45 minutes of aerobic exercise 5-6 times per week. This can be done in one session or broken down into shorter sessions if needed.\n"
      "Severe Depression: Aim for 45 to 60 minutes of aerobic exercise every day of the week. This can be done in one session or broken down into shorter sessions if needed, such as two 30-minute sessions.",
        pathImage: "assets/ta1.png",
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
        title: "2.Cycling",
        description:"Description \n"
            "Cycling offers a sense of freedom and can be an enjoyable way to explore the outdoors or participate in groupactivities. It releases endorphins, improves circulation, reduces stress, and enhances overall mood and well-being",
        pathImage: "assets/cyc.png",
        heightImage: 350,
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
        title: "Recommended Time Period :",
        description:
        "Mild Depression:Aim for 20 to 30 minutes of cycling, three to four times per week. This can be done outdoors or on astationary bike indoors.\n"
            "Moderate Depression:Aim for 30 to 45 minutes of cycling, four to five times per week. Adjust the intensity based on yourfitness level and comfort, whether it's a leisurely ride or a more vigorous workout.\n"
            "Severe Depression:Aim for 45 to 60 minutes of cycling, five to six times per week. Consider incorporating longer rides oradding variety by exploring different routes or terrain.",
        pathImage: "assets/cyc.png",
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
        title: "3.Running",
        description:"Description \n"
            "Running engages various muscle groups, improves cardiovascular health, and releases endorphins, which are natural mood lifters. It can also provide a sense of accomplishment and empowerment as you set and achieve running goals, whether it's completing a certain distance or improving your pace. Running allows for introspection and can serve as a form of meditation.dart or stress relief",
        pathImage: "assets/Run.png",
        heightImage: 350,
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
        title: "Recommended Time Period :",
        description:
        "Mild Depression: Aim for 15 to 20 minutes of running, three to four times per week. Start with a combination of running and walking if needed, gradually increasing the duration of running intervals.\n"
      "Moderate Depression: Aim for 20 to 30 minutes of running, four to five times per week. Adjust the intensity and duration based on your fitness level, incorporating intervals or varying terrain to keep it challenging and engaging.\n"
        "Severe Depression: Aim for 30 to 45 minutes of running, five to six times per week. Consider joining a running group or participating in organized races for social support and motivation.",
        pathImage: "assets/Run.png",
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
