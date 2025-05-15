import 'package:chatbot/depressiontaskscreens/task4slider.dart';
import 'package:flutter/material.dart';
import 'package:chatbot/home.dart';
import 'package:chatbot/recordyourthoughts.dart';
import 'package:chatbot/main.dart';
import 'anxietytaskscreens/task7slider.dart';
import 'dailytask.dart';
import 'depressiontaskscreens/task1slider.dart';
import 'depressiontaskscreens/task2slider.dart';
import 'depressiontaskscreens/task3slider.dart';
import 'depressiontaskscreens/task5slider.dart';
import 'depressiontaskscreens/task6slider.dart';
import 'depressiontaskscreens/task7slider.dart';
import 'depressiontaskscreens/task8.dart';
void main() {
  runApp(const MyApp());
}
class Depressiontask extends StatelessWidget {
  const Depressiontask({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Daily Task',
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
                      imagePath: 'assets/images/depressiont.png',
                      color: Colors.blue,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30.0),
              HomeCard(
                title: '1.Physical Exercise',
                icon: Icons.note,
                color: Colors.purple[100]!,
                fullWidth: true,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const physicalexercise()),
                  );
                },
              ),
              const SizedBox(height: 15.0),
              HomeCard(
                title: '2.Relaxation meditation.dart and mindfulness',
                icon: Icons.note,
                color: Colors.purple[100]!,
                fullWidth: true,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const rmm()),
                  );
                },
              ),
              const SizedBox(height: 15.0),
              HomeCard(
                title: '3.Uplifting Distractions',
                icon: Icons.note,
                color: Colors.purple[100]!,
                fullWidth: true,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const uplifting()),
                  );
                },
              ),
              const SizedBox(height: 15.0),
              HomeCard(
                title: '4.Self Care',
                icon: Icons.note,
                color: Colors.purple[100]!,
                fullWidth: true,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const selfcare()),
                  );
                },
              ),
              const SizedBox(height: 15.0),
              HomeCard(
                title: '5.Social Connection ',
                icon: Icons.note,
                color: Colors.purple[100]!,
                fullWidth: true,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Stayconnected()),
                  );
                },
              ),
              const SizedBox(height: 15.0),
              HomeCard(
                title: '6.Spend time in nature',
                icon: Icons.note,
                color: Colors.purple[100]!,
                fullWidth: true,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const spendtime()),
                  );
                },
              ),
              const SizedBox(height: 15.0),
              HomeCard(
                title: '7. CB Activities',
                icon: Icons.note,
                color: Colors.purple[100]!,
                fullWidth: true,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const CBTS()),
                  );
                },
              ),
              const SizedBox(height: 15.0),
              HomeCard(
                title: '8. Gratitude Journaling',
                icon: Icons.note,
                color: Colors.purple[100]!,
                fullWidth: true,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const gratiSlider()),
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
