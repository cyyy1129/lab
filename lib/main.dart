import 'package:flutter/material.dart';
import 'screen/home.dart';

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
  int _selectedIndex = 0;

  void toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  // Keeping track of the selected index
  void _onNavigationTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // Private widget for the BottomNavigationBar
  BottomNavigationBar _bottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: _selectedIndex,
      onTap: _onNavigationTapped,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.star),
          label: 'Settings',
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: _selectedIndex == 0
          ? HomePage(
              isDarkMode: isDarkMode,
              onToggleTheme: toggleTheme,
              someBar: _bottomNavigationBar(),
            )
          : Scaffold(
              body: const Center(
                child: Text('fill up this page later'),
              ),
              bottomNavigationBar: _bottomNavigationBar(),
            ),
    );
  }
}