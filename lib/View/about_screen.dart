import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        //title: const Text('About EventEase'),
        // backgroundColor: Colors.teal,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // App Logo / Banner (optional)
            Center(
              child: CircleAvatar(
                radius: 50,
                backgroundColor: Colors.teal,
                child: const Icon(Icons.event, size: 50, color: Colors.white),
              ),
            ),
            const SizedBox(height: 20),

            // App Name
            Center(
              child: Text(
                "EventEase Mobile",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal[800],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Description Card
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  "EventEase is a cross-platform event booking application built with Flutter. "
                  "Users can browse events, book tickets, and manage their bookings seamlessly. "
                  "This app uses a FastAPI backend for handling data and authentication.",
                  style: const TextStyle(fontSize: 16, height: 1.5),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Version Info
            Row(
              children: [
                const Icon(Icons.info_outline, color: Colors.grey),
                const SizedBox(width: 10),
                Text(
                  "Version: 1.0.0",
                  style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Footer or additional info
            Center(
              child: Text(
                "© 2025 EventEase. All rights reserved.",
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
