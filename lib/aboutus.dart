// about_us.dart

import 'package:flutter/material.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Us'),
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Text(
          'Welcome to our app! We are dedicated to helping you with your mental health journey. Our app provides various tools and resources to assist you in managing anxiety, stress, and other mental health concerns. Our mission is to provide accessible and reliable support to everyone.',
          style: TextStyle(fontSize: 16.0),
        ),
      ),
    );
  }
}
