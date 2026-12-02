import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.teal.shade50,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.teal,
                    child: CircleAvatar(
                      radius: 46,
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.person,
                        size: 55,
                        color: Colors.teal,
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    'Ayra Fatmatuzzahra',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Identitas',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            Card(
              color: Colors.white,
              child: Column(
                children: [
                  const ListTile(
                    leading: Icon(Icons.person, color: Colors.teal),
                    title: Text('Nama Lengkap'),
                    subtitle: Text('Ayra Fatmatuzzahra'),
                  ),
                  const Divider(),
                  const ListTile(
                    leading: Icon(Icons.school, color: Colors.teal),
                    title: Text('Kelas'),
                    subtitle: Text('XI PPLG 3'),
                  ),
                  const Divider(),
                  const ListTile(
                    leading: Icon(Icons.numbers, color: Colors.teal),
                    title: Text('Nomor Absen'),
                    subtitle: Text('05'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Bio Singkat',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            Card(
              color: Colors.white,
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Saya siswi di SMK Raden Umar Said Kudus '
                  'Jurusan saya adalah PPLG.',
                  style: TextStyle(height: 1.5),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
