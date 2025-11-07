import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mis_lab1_223047/models/Exam.dart';

class DetailsPage extends StatelessWidget{
  const DetailsPage({super.key});

  String _remainingTime(DateTime examDate){
    final now = DateTime.now();
    Duration diff = examDate.difference(now);

    if(diff.isNegative){
      return 'Испитот е завршен!';
    }
    int days = diff.inDays;
    int hours = diff.inHours;
    return '${days} дена, ${hours} часа.';
  }

  @override
  Widget build(BuildContext context) {
    final exam = ModalRoute.of(context)!.settings.arguments as Exam;
    return Scaffold(
      appBar: AppBar(title: Text(exam.subjectName),
      backgroundColor: Colors.green,
      foregroundColor: Colors.white,),
      body: Padding(padding: EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //ime predmet:
          Text(exam.subjectName,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 22),),
          const SizedBox(height: 15,),
          //datum
          Row(
            children: [
              const Icon(Icons.calendar_today, size: 20, color: Colors.grey),
              const SizedBox(width: 8),
              Text(
                '${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year}',
                style: const TextStyle(fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: 10,),
          //vreme
          Row(
            children: [
              const Icon(Icons.access_time, size: 20, color: Colors.grey),
              const SizedBox(width: 8),
              Text(
                '${exam.dateTime.hour}:${exam.dateTime.minute.toString().padLeft(2, '0')}',
                style: const TextStyle(fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: 10,),
          //prostorii
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const Icon(Icons.room, size: 20, color: Colors.grey),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  exam.laboratories.join(', '),
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10,),
          //preostanato vreme
          Row(
            children: [
              const Icon(Icons.timer,size: 16,color: Colors.grey,),
              const SizedBox(width: 8,),
              Text('Преостанато време : ${_remainingTime(exam.dateTime)}',
              style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),)
            ],
          ),
        ],
      ),),
    );
  }

}
