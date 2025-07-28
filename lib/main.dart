import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomePage()); // home page stateful widget se
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController num1Controller = TextEditingController();
  final TextEditingController num2Controller = TextEditingController();
  String message = "calculator";
  String result = "";
  void add() {
    int? n1 = int.tryParse(num1Controller.text.trim());
    int? n2 = int.tryParse(num2Controller.text.trim());
    if (n1 != null && n2 != null) {
      int sum = n1 + n2;
      setState(() {
        result = sum.toString();
      });
    } else {
      setState(() {
        result = "please enter the valid numbers ";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("mera apna app"),
        centerTitle: true,
        backgroundColor: Colors.amber,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(message),
            TextField(
              controller: num1Controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "enter first no",
              ),
            ),
            TextField(
              controller: num2Controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "enter second no",
              ),
            ),
            Text(result),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: add,
        child: Text("Submit"),
      ),
    );
  }
}
