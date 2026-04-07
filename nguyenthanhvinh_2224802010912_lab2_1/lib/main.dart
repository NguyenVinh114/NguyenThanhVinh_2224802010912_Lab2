import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: LayoutApp(),
      ), 
    ); 
  }
}

class LayoutApp extends StatelessWidget {
  const LayoutApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Task 3: Add Padding around widgets
    // return Column(
    //   mainAxisAlignment: MainAxisAlignment.center,

    return Padding( 
      padding: const EdgeInsets.all(20.0), 
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('I\'m in a Column and Centered. The below is a row.'),
          const SizedBox(height: 20),
          
          Row(
            // Task 1: Change Row alignment to MainAxisAlignment.center
            // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            mainAxisAlignment: MainAxisAlignment.center, 
            children: [
              // Task 4: Replace loop with manual Containers
            
        //     for (var color in [Colors.red, Colors.green, Colors.blue])
        //       Container(
        //         width: 100,
        //         height: 100,
        //         color: color,
      
              Container(
                width: 100,
                height: 100,
                color: Colors.red,
              ),
              const SizedBox(width: 10), 
              Container(
                width: 100,
                height: 100,
                color: Colors.green,
              ),
              const SizedBox(width: 10),
              Container(
                width: 100,
                height: 100,
                color: Colors.blue,
              ),
            ],
          ), 
          
          const SizedBox(height: 20),
          
          Stack(
            // Task 2: Change Stack alignment to Alignment.topLeft
            // alignment: Alignment.center,
            alignment: Alignment.topLeft, 
            children: [
              Container(
                width: 300,
                height: 200,
                color: Colors.yellow,
              ), 
              
              const Padding(
                padding: EdgeInsets.all(10.0),
                child: Text(
                  'Stacked on Yellow Box',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ), 
            ],
          ), 
        ],
      ),
    ); 
  }
}