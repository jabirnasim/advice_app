import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:quote_app/screen/second_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white70,
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            var url = Uri.parse('https://api.adviceslip.com/advice');
            var response = await http.get(url);
            print('Response status: ${response.statusCode}');
            print('Response body: ${response.body}');
            var data = jsonDecode(response.body);
            String advice = data['slip']['advice'];
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => SecondScreen(adviceText: advice),
              ),
            );
          },
          child: Text(
            'Get Advice!',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),
        ),
      ),
    );
  }
}
