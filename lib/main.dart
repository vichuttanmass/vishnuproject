import 'package:flutter/material.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Portfolio',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const PortfolioPage(),
    );
  }
}

class PortfolioPage extends StatelessWidget {
  const PortfolioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Portfolio'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Section
            Center(
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 60,
                    backgroundImage: NetworkImage(
                      'https://images.unsplash.com/photo-1500648767791-00dcc994a43',
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    'Vishnujith PP',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Computer Science Engineering Student',
                    style: TextStyle(fontSize: 18, color: Colors.grey[700]),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // About Me
            const Text(
              'About Me',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Divider(),
            const Text(
              'I am a passionate Computer Science Engineering student with an interest in software development, web technologies, and problem-solving. I enjoy learning new technologies and building innovative projects.',
              style: TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 25),

            // Skills
            const Text(
              'Skills',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Divider(),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: const [
                Chip(label: Text('Python')),
                Chip(label: Text('Java')),
                Chip(label: Text('C Programming')),
                Chip(label: Text('Flutter')),
                Chip(label: Text('HTML')),
                Chip(label: Text('CSS')),
                Chip(label: Text('JavaScript')),
                Chip(label: Text('SQL')),
                Chip(label: Text('Data Structures')),
                Chip(label: Text('Git & GitHub')),
                Chip(label: Text('Problem Solving')),
                Chip(label: Text('Machine Learning')),
              ],
            ),

            const SizedBox(height: 25),

            // Education
            const Text(
              'Education',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Divider(),
            Card(
              elevation: 4,
              child: ListTile(
                leading: const Icon(Icons.school),
                title: const Text('B.Tech Computer Science Engineering'),
                subtitle: const Text('Currently Pursuing\n2024 - 2028'),
              ),
            ),

            const SizedBox(height: 25),

            // Projects
            const Text(
              'Projects',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Divider(),

            Card(
              elevation: 4,
              child: ListTile(
                leading: const Icon(Icons.code),
                title: const Text('Student Management System'),
                subtitle: const Text(
                  'A desktop application for managing student records.',
                ),
              ),
            ),

            const SizedBox(height: 10),

            Card(
              elevation: 4,
              child: ListTile(
                leading: const Icon(Icons.phone_android),
                title: const Text('Portfolio App'),
                subtitle: const Text(
                  'A Flutter-based personal portfolio application.',
                ),
              ),
            ),

            const SizedBox(height: 25),

            // Contact
            const Text(
              'Contact',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Divider(),

            const ListTile(
              leading: Icon(Icons.email),
              title: Text('vishnujithpp@example.com'),
            ),

            const ListTile(
              leading: Icon(Icons.phone),
              title: Text('+91 9876543210'),
            ),

            const ListTile(
              leading: Icon(Icons.location_on),
              title: Text('Kerala, India'),
            ),

            const SizedBox(height: 20),

            Center(
              child: ElevatedButton(
                onPressed: () {},
                child: const Text('Download Resume'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
