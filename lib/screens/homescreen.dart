import 'package:bmi_calculator/screens/input_screen.dart';
import 'package:flutter/material.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text('SPORTIF'),
        centerTitle: true,
        
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/mesh.png"), 
            fit: BoxFit.cover, 
          ),
        ),
        
        child: Column(
          children: [
            Center(
              child: Image(image: AssetImage('assets/bmi.png')),
            ),
            Center( 
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const InputScreen()),
                );
              },
              icon: const Icon(Icons.play_arrow),
              label: const Text('Start' , style:TextStyle(fontSize: 18),
              ),
            ),
                  ),
          ],
        ),
      )
      
    );
  }
}
