// Import Flutter Material package
import 'package:flutter/material.dart';

// Main entry point of every Flutter app
void main() {
  runApp(MyApp());
}

// Root widget (Stateless since we don’t need to manage any state)
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Hides the debug banner
      home: Scaffold(
        appBar: AppBar(
          title: Text('My First Flutter App'), // Title bar
          centerTitle: true,
          backgroundColor: Colors.blueAccent,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // Center everything
            children: [
              // Text widget
              Text(
                'Welcome to My Flutter App!',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              SizedBox(height: 20), // Adds spacing

              // ElevatedButton widget
              ElevatedButton(
                onPressed: () {
                  print('Button Pressed! Welcome to Flutter.');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  padding: EdgeInsets.symmetric(horizontal: 25, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  'Click Me',
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),

              SizedBox(height: 30), // Adds spacing

              // Image widget (loads from the internet)
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.network(
                  'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
                  height: 180,
                  width: 180,
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
