import 'package:flutter/material.dart';

class AboutUI extends StatefulWidget {
  const AboutUI({super.key});

  @override
  State<AboutUI> createState() => _AboutUIState();
}

class _AboutUIState extends State<AboutUI> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('สายด่วน THAILAND'),
        backgroundColor: Colors.grey[300],
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 30),
              const Text(
                'ผู้จัดทำ',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),
              Image.asset('assets/icon/logosau.png', width: 120),
              SizedBox(height: 20),
              const Text('มหาวิทยาลัยเอเชียอาคเนย์'),

              const SizedBox(height: 30),
              const CircleAvatar(
                radius: 100,
                backgroundImage: AssetImage('assets/images/naphat.jpg'),
              ),

              const SizedBox(height: 30),
              const Text('รหัสนักศึกษา 6619410059'),
              const Text('ชื่อ-สกุล ณภัทร กัณหาชัย'),
              const Text('อีเมล s6619410059@sau.ac.th'),
              const Text('สาขา คอมพิวเตอร์'),
              const Text('คณะ วิศวกรรมศาสตร์'),
            ],
          ),
        ),
      ),
    );
  }
}
