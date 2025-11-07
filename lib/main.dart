import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mis_lab1_223047/screens/details.dart';
import 'package:mis_lab1_223047/screens/home.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
     return MaterialApp(
       title: 'Распоред за испити - 223047',
       initialRoute: '/',
       routes: {
         '/':(context)=>const MyHomePage(title:'Распоред за испити - 223047'),
         '/details':(context)=>const DetailsPage(),
       },
     );
  }

}