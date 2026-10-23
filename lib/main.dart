import 'package:flutter/material.dart';

void main() {
  runApp(const Towa());
}

class Towa extends StatelessWidget {
  const Towa({super.key});

  //Declaring a function
  void doSomething(){
    print("Bla bla");
  }


  @override
  Widget build(BuildContext context){
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: doSomething,
            icon: const Icon(Icons.no_food),
          ),
          backgroundColor: Colors.blue,
          title: const Text("Hello World"),
        ),
        body: Center(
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
              )

            ],
          ),
        ),
      ),

    );
  }

}

