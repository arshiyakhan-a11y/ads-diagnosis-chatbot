import 'package:chatbot/anxietytaskscreens/task2slider.dart';
import 'package:chatbot/anxietytaskscreens/task3slider.dart';
import 'package:chatbot/anxietytaskscreens/task4slider.dart';
import 'package:chatbot/anxietytaskscreens/task5slider.dart';
import 'package:chatbot/anxietytaskscreens/task6slider.dart';
import 'package:chatbot/anxietytaskscreens/task7slider.dart';
import 'package:chatbot/dailytask.dart';
import 'package:flutter/material.dart';
import 'package:chatbot/home.dart';
import 'package:chatbot/main.dart';
import 'anxietytaskscreens/task1slider.dart';
void main()
{
  runApp(const MyApp());
}
class Anxietytask extends StatelessWidget {
  const Anxietytask({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Anxiety Daily Task',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.purple,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) =>  const Dailytask()),
            );
          },
        ),
      ),
      body: Container(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: 300.0,
                child: PageView(
                  children: const [
                    FlipCard(
                      imagePath: 'assets/images/as.png',
                      color: Colors.blue,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30.0),
              HomeCard(
                title: '1.Get Enough Sleep',
                icon: Icons.note,
                color: Colors.purple[100]!,
                fullWidth: true,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const GetenoughsleepSlider()),
                  );
                },
              ),
              const SizedBox(height: 15.0),
              HomeCard(
                title: '2.Healthy Diet',
                icon: Icons.note,
                color: Colors.purple[100]!,
                fullWidth: true,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const HealthydietSlider()),
                  );
                },
              ),
              const SizedBox(height: 15.0),
              HomeCard(
                title: '3.Social Connection',
                icon: Icons.note,
                color: Colors.purple[100]!,
                fullWidth: true,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const socialSlider()),
                  );
                },
              ),
              const SizedBox(height: 15.0),
              HomeCard(
                title: '4.Physical Exercise',
                icon: Icons.note,
                color: Colors.purple[100]!,
                fullWidth: true,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const physicalSlider()),
                  );
                },
              ),
              const SizedBox(height: 15.0),
              HomeCard(
                title: '5.Deep Breathing',
                icon: Icons.note,
                color: Colors.purple[100]!,
                fullWidth: true,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const deepSlider()),
                  );
                },
              ),
              const SizedBox(height: 15.0),
              HomeCard(
                title: '6.Cognitive-Behavioral Therapy',
                icon: Icons.note,
                color: Colors.purple[100]!,
                fullWidth: true,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const CBTSlider()),
                  );
                },
              ),
              const SizedBox(height: 15.0),
              HomeCard(
                title: '7.Gratitude Journaling',
                icon: Icons.note,
                color: Colors.purple[100]!,
                fullWidth: true,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const gratitudeSlider()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
