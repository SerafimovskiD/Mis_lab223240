import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/exam_model.dart';

class DetailsPage extends StatelessWidget {
  const DetailsPage({super.key});


  @override
  Widget build(BuildContext context) {
    final exam = ModalRoute.of(context)!.settings.arguments as Exam;
    final diference = exam.date.difference(DateTime.now());
    final isFinished = diference.isNegative;
    String Remaining_time;
    if (isFinished) {
      Remaining_time =
          'The exam was passed before ${diference.inDays.abs()} days';
    } else {
      final days = diference.inDays;
      final hours = diference.inHours % 24;
      Remaining_time = "For ${days} days and ${hours} hours";
    }
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(exam.name),
        backgroundColor: isFinished ? Colors.red.shade300 : Colors.blue.shade300,
      ),
      backgroundColor: Colors.green.shade300,
      body: Padding(
        padding: EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                exam.name,
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 25),
            Divider(thickness: 2,color: Colors.black),
            Center(
              child: Text(
                "Date and time: \n ${DateFormat('dd.MM.yyyy HH:mm').format(exam.date)}",
                style: TextStyle(fontSize: 25),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 25),
            Divider(thickness: 2,color: Colors.black),
            Center(
              child: Text(
                "Time remaining: \n $Remaining_time",
                style: TextStyle(fontSize: 25),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 25),
            Divider(thickness: 2,color: Colors.black),
            Center(
              child: Text(
                "Rooms: \n ${exam.rooms.join(', ')}",
                style: TextStyle(fontSize: 25),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
