import 'package:flutter/material.dart';

import '../models/exam_model.dart';
import '../widget/exam_grid.dart';

class MyHomePage extends StatefulWidget {

  const MyHomePage({super.key});


  @override
  State<StatefulWidget> createState()=> _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage>{

   List<Exam> get exams {
    final listExam =[
      Exam(name: "Програмиранје на видео игри",
          date: DateTime(2025,10,28,10,20),
          rooms: ["Лаб138","Лаб215"]
      ),
      Exam(name: "Бази на податоци",
          date: DateTime(2025,11,20,8,30),
          rooms: ["Лаб117","Лаб13"]
      ),
      Exam(name: "Веб Програмирање",
          date: DateTime(2025,11,1,8,00),
          rooms: ["Лаб200в","Лаб138"]
      ),
      Exam(name: "Вовед во наука за податоците",
          date: DateTime(2025,11,23,16,30),
          rooms: ["Лаб12","Лаб13"]
      ),
      Exam(name: "Мобилни информациски системи",
          date: DateTime(2025,11,10,16,0),
          rooms: ["Лаб215","Лаб200"]
      ),
      Exam(name: "Калкулус",
          date: DateTime(2025,11,3,14,00),
          rooms: ["АМФ-МФ","223"]
      ),
      Exam(name: "Дискретна математика",
          date: DateTime(2025,11,16,16,30),
          rooms: ["АМФ-МФ","223"]
      ),
      Exam(name: "Менаџмент на информациски системи",
          date: DateTime(2025,11,15,8,30),
          rooms: ["Лаб12","Лаб200в"]
      ),
      Exam(name: "Алгоритми и податочни структури",
          date: DateTime(2025,11,18,8,0),
          rooms: ["Лаб117","Лаб215"]
      ),
      Exam(name: "Компјутерски мрежи и безбеност",
          date: DateTime(2025,11,21,9,30),
          rooms: ["Лаб138","Лаб13"]
      ),
    ];
    listExam.sort((a,b)=>a.date.compareTo(b.date));
    return listExam;
}


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.yellow.shade400,
        centerTitle: true,
        title: Text(
            "Распоред за испити - 223240",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
            fontSize: 25,
          ),
        ),
      ),
      backgroundColor: Colors.green.shade300,
      body: Padding(
        padding: EdgeInsets.all(12),
        child: ExamGrid(exam:exams),
      ),
      bottomNavigationBar: Container(
        color: Colors.yellow.shade400,
        padding:EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.list_alt,color: Colors.black,size: 30),

            Text(
              "Вкупно испити: ${exams.length}",
              style: TextStyle(
                color: Colors.black,
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}