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
  String message = "Bhai Bol??";
  void updateMessage() {
    setState(() {
      message = "bhai bata!!";
    });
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
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          // crossAxisAlignment: CrossAxisAlignment.center,
          // yaha pe main axis lgana padega  tab exact center me aayega
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.pink.shade50,
                // border: Border.all(color: Colors.black, width: 4),
                borderRadius: BorderRadius.circular(16),
              ),
              height: 100,
              width: 100,
              child: Center(
                child: Text(
                  message,
                  style: TextStyle(color: Colors.pink.shade700),
                ),
              ),
            ),
            // SizedBox(height: 10),
            // Container(
            //   decoration: BoxDecoration(
            //     color: Colors.pink.shade50,
            //     // border: Border.all(color: Colors.black, width: 4),
            //     borderRadius: BorderRadius.circular(8),
            //   ),
            //   height: 100,
            //   width: 100,
            // ),
            // SizedBox(height: 10),
            // Container(
            //   decoration: BoxDecoration(
            //     color: Colors.blue,
            //     // border: Border.all(color: Colors.black, width: 4),
            //     borderRadius: BorderRadius.circular(8),
            //   ),
            //   height: 100,
            //   width: 100,
            // ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: updateMessage,
        child: Text("Submit"),
      ),
    );
  }
}
