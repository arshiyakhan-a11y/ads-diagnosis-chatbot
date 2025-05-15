import 'package:chatbot/anxietytask.dart';
import 'package:chatbot/depressiontask.dart';
import 'package:chatbot/home.dart';
import 'package:flutter/material.dart';
import 'package:chatbot/main.dart';

void main() {
  runApp(const MyApp());
}

class Dailytask extends StatelessWidget {
  const Dailytask({Key? key}) : super(key: key);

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
  icon: const Icon(Icons.arrow_back,color:Colors.white,),
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const Homepage()),
    );
  },
  ),
  ),
  body: Container(
  padding: const EdgeInsets.all(20.0),
  child: Column(
  crossAxisAlignment: CrossAxisAlignment.stretch,
  children: [
  SizedBox(
  height: 300.0,
  child: PageView(
  children: const [
  FlipCard(
  imagePath: 'assets/images/za.jpg',
  color: Colors.blue,
  ),
  ],
  ),
  ),
  const SizedBox(height: 30.0),
  HomeCard(
  title: 'Anxiety DailyTask',
  icon: Icons.note,
  color: Colors.purple[100]!,
  fullWidth: true,
  onTap: () {
  Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => const Anxietytask()),
  );
  },
  ),
  const SizedBox(height: 15.0),
  HomeCard(
  title: 'Depression DailyTask',
  icon: Icons.note,
  color: Colors.purple[100]!,
  fullWidth: true,
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const Depressiontask()),
      );
    }
  )
  ],
  ),
  ),
  );
  }
  }
