
import 'package:chatbot/dailytask.dart';
import 'package:chatbot/recordyourthoughts.dart';
import 'package:chatbot/selfassesment/anxiety.dart';
import 'package:chatbot/selfassesment/selfassesment.dart';
import 'package:chatbot/main.dart';
import 'package:flutter/material.dart';

import 'aboutus.dart';
import 'blogs.dart';
import 'chatbot/pages/chat_page.dart';
import 'contactus.dart';
import 'doctorconsultation.dart';
import 'login.dart';
import 'meditation.dart';

void main() {
  runApp(const Homepage());
}

class Homepage extends StatelessWidget {
  const Homepage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ADS Diagnosis',
      theme: ThemeData(
        primarySwatch: Colors.purple,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Home',
          style: TextStyle(color: Colors.white), // Set app bar text color to white
        ),
        backgroundColor: Colors.purple,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.purple,
              ),
              child: Text(
                'Setting',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
            ListTile(
              title: const Text(
                'Contact Us',
                style: TextStyle(color: Colors.black87), // Set drawer item text color to black
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ContactUsScreen()),
                ); // Add your contact us logic here
              },
            ),
            ListTile(
              title: const Text(
                'About Us',
                style: TextStyle(color: Colors.black87), // Set drawer item text color to black
              ),
              onTap: () {
    Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => const AboutUsScreen()),
    );// Add your about us logic here
              },
            ),

            ListTile(
              title: const Text(
                'Logout',
                style: TextStyle(color: Colors.black87), // Set drawer item text color to black
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Login()),
                );
              },
            ),
          ],
        ),
      ),
      body: Container(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 200.0,
              child: PageView(
                children: const [
                  FlipCard(
                    imagePath: 'assets/images/ASX.png',
                    color: Colors.blue,
                  ),
                  FlipCard(
                    imagePath: 'assets/men.png',
                    color: Colors.blue,
                  ),
                  FlipCard(
                    imagePath: 'assets/aaa.png',
                    color: Colors.green,
                  ),
                  FlipCard(
                    imagePath: 'assets/scch.png',
                    color: Colors.orange,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20.0),
            HomeCard(
              title: 'Record Your Thoughts',
              icon: Icons.note,
              color: Colors.purple[100]!,
              fullWidth: true,
              onTap: () {
                // Navigate to Chatbot screen
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => RecordThoughtsApp()),
                );
              },
            ),
            const SizedBox(height: 20.0),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 20.0,
                mainAxisSpacing: 20.0,
                children: <Widget>[
                  HomeCard(
                    title: 'Self Assessment',
                    icon: Icons.assignment,
                    color: Colors.purple[300]!,
                    onTap: () {
                      // Navigate to Self Assessment screen
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Selfass()),
                      );
                    },
                  ),
                  HomeCard(
                    title: 'Chatbot',
                    icon: Icons.chat,
                    color: Colors.purple[200]!,
                    onTap: () {
                      // Navigate to Chatbot screen
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ChatPage()),
                      );
                    },
                  ),
                  HomeCard(
                    title: 'Blogs',
                    icon: Icons.library_books,
                    color: Colors.purple[400]!,
                    onTap: () {
                      // Navigate to Blogs screen
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => MotivationalApp()),
                      );
                    },
                  ),
                  HomeCard(
                    title: 'Meditation',
                    icon: Icons.self_improvement,
                    color: Colors.purple[500]!,
                    onTap: () {
                      // Navigate to Meditation screen
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const meditation()),
                      );
                    },
                  ),
                  HomeCard(
                    title: 'Daily Task',
                    icon: Icons.task,
                    color: Colors.purple[600]!,
                    onTap: () {
                      // Navigate to Daily Task screen
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Dailytask()),
                      );
                    },
                  ),
                  HomeCard(
                    title: 'Doctor Consultation',
                    icon: Icons.local_hospital,
                    color: Colors.purple[700]!,
                    onTap: () {
                      // Navigate to Doctor Consultation screen
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const DoctorCons()),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FlipCard extends StatelessWidget {
  final String imagePath;
  final Color color;

  const FlipCard({
    Key? key,
    required this.imagePath,
    required this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      child: Image.asset(
        imagePath,
        fit: BoxFit.cover,
      ),
    );
  }
}

class HomeCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final bool fullWidth;
  final VoidCallback? onTap;

  const HomeCard({
    Key? key,
    required this.title,
    required this.icon,
    required this.color,
    this.fullWidth = false,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15.0),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 40.0,
                color: color,
              ),
              const SizedBox(height: 10.0),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Screens for navigation
class ChatbotScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Chatbot'),
      ),
      body: Center(
        child: Text('Chatbot Screen'),
      ),
    );
  }
}

class SelfAssessmentScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Self Assessment'),
      ),
      body: Center(
        child: Text('Self Assessment Screen'),
      ),
    );
  }
}

class BlogsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Blogs'),
      ),
      body: Center(
        child: Text('Blogs Screen'),
      ),
    );
  }
}

class MeditationScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Meditation'),
      ),
      body: Center(
        child: Text('Meditation Screen'),
      ),
    );
  }
}

class DailyTaskScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Daily Task'),
      ),
      body: Center(
        child: Text('Daily Task Screen'),
      ),
    );
  }
}


class DoctorConsultationScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Doctor Consultation'),
      ),
      body: Center(
        child: Text('Doctor Consultation Screen'),
      ),
    );
  }
}
