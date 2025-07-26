import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("mer apna app"),
          centerTitle: true,
          backgroundColor: Colors.amber,
        ),
        body: Center(
          //sirf centre daalne se kaam nhi chalega , top center me aayega
          // child: Container(color: Colors.green, width: 100, height: 100),
          child: Column(
            mainAxisAlignment: MainAxisAlignment
                .center, // yaha pe main axis lgana padega  tab exact center me aayega
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.blue,
                  // border: Border.all(color: Colors.black, width: 4),
                  borderRadius: BorderRadius.circular(8),
                ),
                height: 100,
                width: 100,
              ),
              SizedBox(height: 10),
              Container(
                decoration: BoxDecoration(
                  color: Colors.blue,
                  // border: Border.all(color: Colors.black, width: 4),
                  borderRadius: BorderRadius.circular(8),
                ),
                height: 100,
                width: 100,
              ),
              SizedBox(height: 10),
              Container(
                decoration: BoxDecoration(
                  color: Colors.blue,
                  // border: Border.all(color: Colors.black, width: 4),
                  borderRadius: BorderRadius.circular(8),
                ),
                height: 100,
                width: 100,
              ),
              SizedBox(height: 10),
              Container(
                decoration: BoxDecoration(
                  color: Colors.blue,
                  // border: Border.all(color: Colors.black, width: 4),
                  borderRadius: BorderRadius.circular(8),
                ),
                height: 100,
                width: 100,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
