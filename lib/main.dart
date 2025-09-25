import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Global Reciprocal Colleges',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.red,
        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: Colors.red,
          secondary: Colors.redAccent,
        ),
        scaffoldBackgroundColor: Colors.white70,
      ),
      home: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPage();
}

class _MainPage extends State<MainPage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),
    const InfoPage(
      title: "COLLEGE OF EDUCATION",
      description: "GRC - College of Education offers BSEd (majors in English, Filipino, Social Studies) and BEEd (Generalist). These four-year programs cover core teaching competencies set by CHED and include 108 hours of field study and 600 hours of practice teaching in partner schools, ensuring hands-on experience with professional guidance.",
      imageUrl: "https://raw.githubusercontent.com/susijade/Wala-lang/refs/heads/main/3.jpg",
    ),
    const InfoPage(
      title: "COLLEGE OF ACCOUNTANCY",
      description: "GRC’s BS in Accountancy (BSA) is a four-year program that prepares students for careers in public and professional accounting. Grounded in the values of Fortitude, Excellence, and Uprightness, it trains graduates in auditing, taxation, financial reporting, and advisory services to support sound economic decision-making.",
      imageUrl: "https://raw.githubusercontent.com/susijade/Wala-lang/refs/heads/main/1.jpg",
    ),
    const InfoPage(
      title: "COLLEGE OF COMPUTER STUDIES",
      description: "GRC’s BS in Information Technology is a four-year program focused on the use of hardware and software technologies to design, manage, and maintain IT infrastructure. It prepares graduates to develop and apply computing solutions that meet the operational needs of organizations.",
      imageUrl: "https://raw.githubusercontent.com/susijade/Wala-lang/refs/heads/main/4.jpg",
    ),
    const InfoPage(
      title: "COLLEGE OF BUSINESS ADMINISTRATION",
      description: "GRC’s Bachelor of Science in Business Administration major in Marketing Management is a four-year program designed to develop graduates with strong values, technical skills, and industry-relevant competencies. It prepares students for careers in marketing, market research, advertising, and public relations, meeting the demands of a fast-evolving business landscape.",
      imageUrl: "https://raw.githubusercontent.com/susijade/Wala-lang/refs/heads/main/2.jpg",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold (
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "HOME"),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: "COE"),
          BottomNavigationBarItem(icon: Icon(Icons.account_balance_rounded), label: "COA"),
          BottomNavigationBarItem(icon: Icon(Icons.computer_sharp), label: "CCS"),
          BottomNavigationBarItem(icon: Icon(Icons.add_business_outlined), label: "CBAE"),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "WELCOME TO GRC!",
            style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold, color: Colors.red),
          ),
          const SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: Image.network(
                "https://media.licdn.com/dms/image/C560BAQFFiR2IYmFM8A/company-logo_200_200/0/1607082150098?e=2147483647&v=beta&t=qt02ltiO6tRAyCWqWB0eQcK1sC186hOtRqNLw4rrPE0",
              width: 400,
              height: 400,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}

class InfoPage extends StatelessWidget {
  final String title;
  final String description;
  final String imageUrl;

  const InfoPage({
    super.key,
    required this.title,
    required this.description,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), backgroundColor: Colors.red),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.red, width: 4),
                borderRadius: BorderRadius.circular(10),
              ),
              child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                imageUrl,
                width: 400,
                height: 400,
                fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 20),

            Text(
              description,
              style: const TextStyle(fontSize: 20,  color: Colors.black87),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}