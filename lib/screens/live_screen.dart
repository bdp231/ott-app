import 'package:flutter/material.dart';

class LiveScreen extends StatelessWidget {
  const LiveScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A0B2E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A0B2E),
        elevation: 0.0,
        title: const Text(
          'Live',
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
              Icons.live_tv,
              size: 80,
              color: Colors.grey[600],
            ),
            const SizedBox(height: 20.0),
            Text(
              'Live Streaming Coming Soon',
              style: TextStyle(
                color: Colors.grey[300],
                fontSize: 18.0,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8.0),
            Text(
              'Watch live events and shows in real-time',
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
