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
        scaffoldBackgroundColor: Colors.grey,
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
      description: "GRC - College of Education offers (BSED)",
      imageUrl: "https://raw.githubusercontent.com/susijade/Wala-lang/refs/heads/main/3.jpg",
    ),
    const InfoPage(
      title: "COLLEGE OF ACCOUNTANCY",
      description: "GRC’s BS in Accountancy (BSA)",
      imageUrl: "https://raw.githubusercontent.com/susijade/Wala-lang/refs/heads/main/1.jpg",
    ),
    const InfoPage(
      title: "COLLEGE OF COMPUTER STUDIES",
      description: "GRC’s BS in Information Technology (BSIT)",
      imageUrl: "https://raw.githubusercontent.com/susijade/Wala-lang/refs/heads/main/4.jpg",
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
          BottomNavigationBarItem(icon: Icon(Icons.money_sharp), label: "COA"),
          BottomNavigationBarItem(icon: Icon(Icons.system_security_update_good_outlined), label: "CCS"),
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
            style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold, color: Colors.brown),
          ),
          const SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: Image.network(
              "https://www.google.com/url?sa=i&url=https%3A%2F%2Fwww.facebook.com%2Fp%2FGlobal-Reciprocal-Colleges-Official-100077603808387%2F&psig=AOvVaw1PnTk_fqGwHlVaYEBMcp4w&ust=1759571830388000&source=images&cd=vfe&opi=89978449&ved=0CBUQjRxqFwoTCKCy6oDih5ADFQAAAAAdAAAAABAi",
              width: 600,
              height: 600,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: 10),
          Text('Mission',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.brown[700],
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 10),
          Text('',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.brown[700],
            ),
            textAlign: TextAlign.center,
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
      appBar: AppBar(title: Text(title), backgroundColor: Colors.brown),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black87, width: 4),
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