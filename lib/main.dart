import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: HomePage(),
    );
  }
}


class HomePage extends StatefulWidget {
  const HomePage ({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>{
  int currentIndex = 0;

  final List<Widget> pages  = [
    HomeContent(),
    //Content(),
  ];

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text("Iann"),
      ),
      body: pages[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,

        onTap: (index) {
          setState(() {
          currentIndex = index;
          });
        },

        items: const [
        BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
        ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context){
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Halo aku Rayyan",
                style: TextStyle(
                  color: Colors.black
                ),
          ),
          const Padding(padding: EdgeInsets.only(bottom: 30)),
          Container(
            width: 400,
            height: 20,
            color: Colors.blue,
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 50,
                  color: Colors.green ,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Container(
                  height: 50,
                  color: Colors.blueAccent ,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}