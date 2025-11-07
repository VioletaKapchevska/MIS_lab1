import 'package:flutter/cupertino.dart';
import 'package:mis_lab1_223047/models/Exam.dart';
import 'package:mis_lab1_223047/widgets/exam_card.dart';

class ExamList extends StatefulWidget{
  final List<Exam> exams;

  const ExamList({super.key, required this.exams});
  @override
  State<StatefulWidget> createState()=>_ExamListState();

}

class _ExamListState extends State<ExamList>{

  @override
  Widget build(BuildContext context) {
     return ListView.builder(
         itemCount: widget.exams.length,
         itemBuilder: (context,index){
           return ExamCard(exam:widget.exams[index]);
         });
  }

}