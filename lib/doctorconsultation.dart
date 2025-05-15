import 'package:chatbot/home.dart';
import 'package:flutter/material.dart';
import 'package:intro_slider/intro_slider.dart';
import 'package:chatbot/marham.dart'; // Make sure to update the import path correctly

import '../anxietytask.dart';
import '../depressiontask.dart';
import 'marham.dart';

class DoctorCons extends StatefulWidget {
  const DoctorCons({Key? key}) : super(key: key);

  @override
  _IntroSliderDemoState createState() => _IntroSliderDemoState();
}

class _IntroSliderDemoState extends State<DoctorCons> {
  List<Slide> slides = [];
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();

    slides.add(
      Slide(
        title: "Doctor Consultation",
        description:
        "This provides patients with all necessary details for scheduling and attending their consultation, ensuring they are well-prepared for their visit.",
        pathImage: "assets/doc.png",
        heightImage: 350,
        widthImage: 250,
        backgroundColor: Colors.purple,
        styleTitle: const TextStyle(
          color: Colors.white,
          fontSize: 28.0,
          height: 2,
          fontWeight: FontWeight.bold,
        ),
        styleDescription: const TextStyle(
          color: Colors.white,
          fontSize: 18.0,
          fontWeight: FontWeight.bold,
        ),
      ),
    );

    slides.add(
      Slide(
        widgetTitle: Container(
          child: Column(
            children: <Widget>[
              Image.asset(
                "assets/doc.png",
                height: 350,
                width: 250,
              ),
              const SizedBox(height: 20),
              const Text(
                "Doctor Consultation",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28.0,
                  height: 2,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "Click button to consult with doctors.",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const MyWebsite()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.purple, backgroundColor: Colors.white, // Text color
                ),
                child: const Text("Consult Doctors"),
              ),
            ],
          ),
        ),
        backgroundColor: Colors.purple,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IntroSlider(
        slides: slides,
        colorActiveDot: Colors.white,
        showNextBtn: true,
        showSkipBtn: true,
        skipButtonStyle: TextButton.styleFrom(
          foregroundColor: Colors.white,
        ),
        nextButtonStyle: TextButton.styleFrom(
          foregroundColor: Colors.white,
        ),
        doneButtonStyle: TextButton.styleFrom(
          foregroundColor: Colors.white,
        ),
        onDonePress: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const Homepage()),
          );
        },
        onSkipPress: () {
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
}
