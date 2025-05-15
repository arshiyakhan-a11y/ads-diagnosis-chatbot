// contact_us.dart

import 'package:flutter/material.dart';

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact Us'),
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Text(
          'If you have any questions or need support, feel free to contact us at:\n\nEmail: support@mentalhealthapp.com\nPhone:03246289262\nAddress: 123 Mental Health St, sialkot City, Healthland\n\nWe are here to help you!',
          style: TextStyle(fontSize: 16.0),
        ),
      ),
    );
  }
}
