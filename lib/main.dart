import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final fortuneList = [
    "You will have a great day!",
    "Good news is coming your way.",
    "You will meet someone special soon.",
    "Your hard work will pay off.",
    "A pleasant surprise is in store for you.",
  ];
  String _currentFortune = "";
  void _randomFortune() {
    var random = Random();
    int fortuneIndex = random.nextInt(fortuneList.length);
    setState(() {
      _currentFortune = fortuneList[fortuneIndex];
    });
    print(_currentFortune);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("flutter demo home page"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text("your fortune is:", style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),),
            Card(child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                _currentFortune,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),),
            ElevatedButton(onPressed: _randomFortune, child: Text("Get fortune"))
          ],
        ),
      ),
      //floatingActionButton: FloatingActionButton(
       // onPressed: _randomFortune,
       // tooltip: 'Increment',
      //  child: const Icon(Icons.add),
      //),
    );
  }
}
