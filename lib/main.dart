import 'package:flutter/material.dart';
import 'package:mis_lab1/screens/details.dart';
import 'package:mis_lab1/screens/home.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Распоред за испити',
      theme: ThemeData(
      ),
      routes: {
        "/": (context) => const MyHomePage(),
        "/details":(context)=>const DetailsPage()
      },
    );
  }
}


