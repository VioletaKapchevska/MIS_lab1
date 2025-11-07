class Exam{
 String subjectName;
 DateTime dateTime;
 List<String> laboratories;

 Exam({required this.subjectName,required this.dateTime, required this.laboratories});

 Map<String, dynamic> toJson() => {
   'subjectName':subjectName,
   'dateTime':dateTime,
   'laboratories':laboratories,
 };

}