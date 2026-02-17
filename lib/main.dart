import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:providerapicall/screens/myhomepage.dart';
import 'package:providerapicall/provider/provider/todo_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  ChangeNotifierProvider(create: (context)=>TodoProvider(),
  child:    MaterialApp(
    
      debugShowCheckedModeBanner: false,
      home:  MyHomePage(),
  ),
    );
  }
}