import 'package:flutter/material.dart';

class SportsScreen extends StatelessWidget {
  const SportsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A0B2E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A0B2E),
        elevation: 0.0,
        title: const Text(
          'Sports',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.sports_basketball,
              size: 80,
              color: Colors.grey[600],
            ),
            const SizedBox(height: 20.0),
            Text(
              'Sports Content Coming Soon',
              style: TextStyle(
                color: Colors.grey[300],
                fontSize: 18.0,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8.0),
            Text(
              'Exciting sports events and content will be available soon',
              style: TextStyle(
                color: Colors.grey[500],
                fontSize: 14.0,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
