import 'package:flutter/material.dart';
import 'components/profile_card.dart';
import 'components/mood_selector.dart';

void main() {
  runApp(const Towa());
}

class Towa extends StatefulWidget {
  const Towa({super.key});

  @override
  State<Towa> createState() => _TowaState();
}

class _TowaState extends State<Towa> {
  bool isDarkMode = false;

  void toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  void doSomething() {}

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: doSomething,
            icon: const Icon(Icons.no_food),
          ),
          backgroundColor: Colors.blue,
          title: const Text("Profile"),
          actions: [
            IconButton(
              onPressed: toggleTheme,
              tooltip: isDarkMode ? 'Switch to light mode' : 'Switch to dark mode',
              icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),
              ClipOval(
                child: Image.asset(
                  'asset/images/kokHao.png',
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Kok Hao",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 50),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(88.888),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.school, size: 17, color: Colors.yellow),
                    SizedBox(width: 4),
                    Text(
                      "Student",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const MoodSelector(),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: const Wrap(
                  alignment: WrapAlignment.spaceEvenly,
                  spacing: 12,
                  runSpacing: 16,
                  children: [
                   ProfileCard(
                    imagePath: 'asset/images/aot.png',
                    title: 'Come, let me pat ur head',
                    color: Colors.yellowAccent,
                    number: 1,
                  ),
                  ProfileCard(
                    imagePath: 'asset/images/jojo.png',
                    title: 'Yes or No?',
                    color: Colors.purpleAccent,
                    number: 2,
                  ),
                  ProfileCard(
                    imagePath: 'asset/images/gintama1.jpg',
                    title: 'What?!',
                    color: Colors.orangeAccent,
                    number: 3,
                  ),
                  ProfileCard(
                    imagePath: 'asset/images/gintama2.jpg',
                    title: 'Yeah, we r cooked',
                    color: Colors.lightBlueAccent,
                  ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
