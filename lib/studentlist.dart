import 'package:flutter/material.dart';
import 'package:nursyazanainsyirahbintimahat_a2/studentdigitalid.dart';

class StudentListPage extends StatefulWidget {
  const StudentListPage({super.key});

  @override
  State<StudentListPage> createState() => _StudentListPageState();
}

class _StudentListPageState extends State<StudentListPage> {

  final List<Map<String, String>> students = [
    {
      'image': 'https://cdn-icons-png.freepik.com/512/9166/9166937.png',
      'name': 'syasya',
      'class' : '4A',
      'student id number': '01',
      'student email address': 'syasya@gmail.com',
      'student phone number': '0129782580',
      'student academic advisor' : 'Puan Wan'
    },
    {
      'image': 'https://cdn-icons-png.freepik.com/512/9166/9166937.png',
      'name': 'akmal',
      'class' : '4A',
      'student id number': '02',
      'student email address': 'akmal@gmail.com',
      'student phone number': '0120522580',
      'student academic advisor' : 'Puan Kamilia'
    },
    {
      'image': 'https://cdn-icons-png.freepik.com/512/9166/9166937.png',
      'name': 'aisyah',
      'class' : '4A',
      'student id number': '03',
      'student email address': 'aisyah@gmail.com',
      'student phone number': '0122502580',
      'student academic advisor' : 'Puan Amelia'
    },
    {
      'image': 'https://cdn-icons-png.freepik.com/512/9166/9166937.png',
      'name': 'danial',
      'class' : '4A',
      'student id number': '04',
      'student email address': 'danial@gmail.com',
      'student phone number': '01294432580',
      'student academic advisor' : 'Puan Siti'
    },
    {
      'image': 'https://cdn-icons-png.freepik.com/512/9166/9166937.png',
      'name': 'hakim',
      'class' : '4A',
      'student id number': '05',
      'student email address': 'hakim@gmail.com',
      'student phone number': '0123442580',
      'student academic advisor' : 'Puan Nur'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xCCF06292),
        title: Text('My Digital ID', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(8.0),
          child: Column(
            children: [
              SizedBox(height: 100,),
              Expanded(
                child: ListView.builder(
                  itemCount: students.length,
                  itemBuilder: (context, index) {
                    final student = students[index];
                    return
                      Card(
                        color: Color(0xFFFD9D9D9),
                        child: ListTile(
                          leading: Image.network(student['image']!, width: 60, height: 60),
                          title: Text('${student['name']}'),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(student['class']!)],
                          ),
                          trailing: IconButton(
                            icon: Icon(Icons.arrow_right),
                            onPressed: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => StudentDigitalIdPage(student: student),
                              ),
                              );
                            },
                          ),
                        ),
                      );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
