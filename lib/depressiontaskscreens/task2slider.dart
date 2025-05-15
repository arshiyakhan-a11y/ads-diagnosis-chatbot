import 'package:flutter/material.dart';
import 'package:intro_slider/intro_slider.dart';

import '../anxietytask.dart';
import '../depressiontask.dart';

class rmm extends StatefulWidget {
  const rmm({Key? key}) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api
  _IntroSliderDemoState createState() => _IntroSliderDemoState();
}

class _IntroSliderDemoState extends State<rmm> {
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
        title: "1.Body Scan",
        description:"Description \n"
            "Start from your toes and gradually move your focus upward, paying attention to each part of your body. Notice any sensations, tension, or areas of discomfort. As you become aware of each body part, consciously relax it and let go of any tension you may be holding.",
        pathImage: "assets/body.png",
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
        "Mild Depression:Aim for 10 to 15 minutes of body scan practice, three to four times per week. Find a quiet and comfortable space where you can lie down or sit without distractions.\n"
            "Moderate Depression: Aim for 15 to 20 minutes of body scan practice, four to five times per week. Consider incorporating body scan sessions into your daily routine, such as before bedtime or during a break in the day.\n"
            "Severe Depression:Aim for 20 to 30 minutes of body scan practice, five to six times per week. Prioritize regular practice and use the body scan as a tool for self-care and stress management.",
        pathImage: "assets/body.png",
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
        title: "2.Mindfulness Meditation",
        description:"Description \n"
            "Sit quietly and bring your attention to the present moment. Notice your thoughts, feelings, and bodily sensations without judgment. Allow them to come and go, like clouds passing through the sky. You can focus on your breath, a specific object, or simply observe whatever arises in your awareness.",
        pathImage: "assets/med.png",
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
        "Mild Depression: Start with 5-10 minutes per session, once or twice a day.\n"
            "Moderate Depression:Increase to 10-20 minutes per session, once or twice a day.\n"
            "Severe Depression:Aim for 20-30 minutes per session, once or twice a day.",
        pathImage: "assets/med.png",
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
        title: "3.(PMR)",
        description:"Description \n"
            "Progressive Muscle Relaxation:Tense each muscle group in your body for a few seconds, then slowly release the tension, focusing on the feeling of relaxation. Start with your toes and work your way up to your head, systematically relaxing each muscle group. Give me the time period of these thing in every level of depression.",
        pathImage: "assets/Yoga.png",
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
        "Mild Depression: Begin with 10-15 minutes per session, a few times per week.\n"
    "Moderate Depression: Extend to 15-20 minutes per session, 3-4 times per week.\n"
    "Severe Depression: Maintain 15-20 minutes per session, at least 4-5 times per",
        pathImage: "assets/Yoga.png",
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
