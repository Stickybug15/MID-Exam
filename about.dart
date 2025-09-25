import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My About Me'),
        backgroundColor: Colors.blue,
        centerTitle: true,

      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0),
            child: Text(
              "I'm Ryan Pantua 3rd Year College at Global Reciprocal College!",
              style: TextStyle(fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Colors.black,


              ),
              textAlign: TextAlign.center,
            ),
          )
        ],
      ),
    );
  }
}