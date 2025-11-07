import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../models/Exam.dart';
import '../widgets/exam_list.dart';

class MyHomePage extends StatefulWidget{
  final String title;
  const MyHomePage({super.key, required this.title});

  @override
  State<StatefulWidget> createState()=>_MyHomePageState();

}

class _MyHomePageState extends State<MyHomePage>{
  final List<Exam> exams = [
    Exam(
      subjectName: 'Структурно програмирање',
      dateTime: DateTime(2025, 10, 10, 9, 0),
      laboratories: ['Лаб. 138', 'Лаб. 200В'],
    ),
    Exam(
      subjectName: 'Објектно програмирање',
      dateTime: DateTime(2025, 12, 11, 14, 0),
      laboratories: ['Лаб 13'],
    ),
    Exam(
      subjectName: 'МИС',
      dateTime: DateTime(2025, 12, 12, 10, 30),
      laboratories: ['Лаб 215'],
    ),
    Exam(
      subjectName: 'Оперативни системи',
      dateTime: DateTime(2025, 12, 13, 13, 0),
      laboratories: ['Лаб 12'],
    ),
    Exam(
      subjectName: 'Дискретна математика',
      dateTime: DateTime(2025, 12, 14, 9, 30),
      laboratories: ['Лаб 200АВ'],
    ),
    Exam(
      subjectName: 'Маркетинг',
      dateTime: DateTime(2025, 12, 16, 15, 0),
      laboratories: ['Лаб 13', 'Лаб 215'],
    ),
    Exam(
      subjectName: 'Бизнис статистика',
      dateTime: DateTime(2025, 12, 15, 11, 0),
      laboratories: ['Лаб. 138'],
    ),
    Exam(
      subjectName: 'Алгоритми и податочни структури',
      dateTime: DateTime(2025, 12, 17, 10, 0),
      laboratories: ['Лаб 12'],
    ),
    Exam(
      subjectName: 'Веб програмирање',
      dateTime: DateTime(2025, 12, 19, 9, 0),
      laboratories: ['Лаб 200АВ', 'Лаб 138'],
    ),
    Exam(
      subjectName: 'Бази на податоци',
      dateTime: DateTime(2025, 12, 18, 14, 30),
      laboratories: ['Лаб 200В'],
    ),
  ];

  @override
  void initState() {
    super.initState();
    exams.sort((a,b)=>a.dateTime.compareTo(b.dateTime));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: ExamList(exams: exams),
      bottomNavigationBar: BottomAppBar(
        color: Colors.green,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Text(
            "Вкупно испити: ${exams.length}",
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

}

