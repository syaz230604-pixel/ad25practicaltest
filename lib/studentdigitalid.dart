import 'package:flutter/material.dart';

class StudentDigitalIdPage extends StatelessWidget {
  final Map<String, String> student;

  const StudentDigitalIdPage({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xCCF06292),
        title: Text(
          'Student Digital ID',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(student['image']!, height: 200),
            SizedBox(height: 10),
            Text('student id number:', style: TextStyle(fontWeight: FontWeight.bold),),
            Text(student['student id number']!,
                style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold)),
            SizedBox(height: 5),
            Text('student email address:', style: TextStyle(fontWeight: FontWeight.bold),),
            Text(student['student email address']!,
                style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold)),
            SizedBox(height: 5),
            Text('student phone number:', style: TextStyle(fontWeight: FontWeight.bold),),
            Text(student['student phone number']!,
                style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold)),
            SizedBox(height: 5),
            Text('student academic advisor:', style: TextStyle(fontWeight: FontWeight.bold),),
            Text(student['student academic advisor']!,
                style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
