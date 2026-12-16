import 'package:flutter/material.dart';

void main() {
  runApp(const Towa());
}

class Towa extends StatelessWidget {
  const Towa({super.key});

  // Declaring a function
  void doSomething() {
    //print("Bla bla");
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: doSomething,
            icon: const Icon(Icons.no_food),
          ), 
          backgroundColor: Colors.blue,
          title: const Text("Profile"),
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
              const SizedBox(height: 40),
             Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Wrap(
                  alignment: WrapAlignment.spaceEvenly,
                  spacing: 12,
                  runSpacing: 16,
                    children: [
                    // 1st cardd
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: const BoxDecoration(
                        color: Colors.yellowAccent,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(
                            'asset/images/aot.png',
                            width: 300,
                          ), 
                          const SizedBox(height: 10),
                          const Text("80%"),
                          const SizedBox(height: 10),
                          const Text("W Sanjay"),
                        ],
                      ), 
                    ), 
                    
                    // 2nd card
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: const BoxDecoration(
                        color: Colors.purpleAccent,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(
                            'asset/images/aot.png',
                            width: 300,
                          ), 
                          const SizedBox(height: 10),
                          const Text("80%"),
                          const SizedBox(height: 10),
                          const Text("W Sanjay"),
                        ],
                      ), 
                    ), 

                    // 3rd card
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: const BoxDecoration(
                        color: Colors.yellowAccent,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(
                            'asset/images/aot.png',
                            width: 300,
                          ), 
                          const SizedBox(height: 10),
                          const Text("80%"),
                          const SizedBox(height: 10),
                          const Text("W Sanjay"),
                        ],
                      ), 
                    ), 
                  ],
                ), 
              ), 
            ], // Column children
          ), 
        ), 
      ), 
    ); 
  }
}