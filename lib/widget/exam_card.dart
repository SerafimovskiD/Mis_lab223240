import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mis_lab1/models/exam_model.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;

  const ExamCard({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final isFinished = exam.date.isBefore(now);

    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,"/details",arguments: exam
        );
      },
      child: Card(
        color: isFinished ? Colors.red : Colors.blue,
        elevation: 5,
        shadowColor: Colors.black.withOpacity(0.5),
        shape: RoundedRectangleBorder(
          side: BorderSide(
            color: Colors.black,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              Text(
                exam.name,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 12),
              Row(
                children: [
                  Icon(Icons.date_range, color: Colors.black),
                  SizedBox(width: 6),
                  Text(
                    DateFormat('dd.MM.yyyy HH:mm').format(exam.date),
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              Row(
                children: [
                  Icon(Icons.meeting_room, color: Colors.black),
                  SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      exam.rooms.join(', '),
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}