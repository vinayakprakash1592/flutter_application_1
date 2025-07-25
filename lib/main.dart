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
        body: Center(child: Text("hello vinayak")),
      ),
    );
  }
}
//return hmesa material app hi karna hai.. container ya place holder nhi 
//aur yaad rakna materail aap k baad home : home matlab jaise load hoga kaun sa page dikhega 
// to wo bhi khali nhi chhodna hai matlab home design karna hai , scaffold ka madad se. 
// scaffold ke andar app bar , body , floating action button.. aur bhi bhut kuchh hai jo 
// tum use kar k ek page baan sakta hai jo home ke liye jaruri hai.

//matlab ki aisa nhi ho jaye ki tum page load hua aur khali , blank black nhi aana chahiye..

