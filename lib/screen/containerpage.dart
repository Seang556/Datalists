import 'package:flutter/material.dart';

class MyContainerPage extends StatelessWidget {
  const MyContainerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: const Text("Expanded Layout"),
        centerTitle: true,
      ),

      body: Column(
        children: [
          Container(
            width: double.infinity,
            height: 70,
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.purple,
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Center(
              child: Text(
                "HEADER",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          Expanded(
            child: Row(
              children: [
                buildItem(Colors.blue, Colors.black54, Icons.home, "HOME"),
                buildItem(Colors.green, Colors.black54, Icons.info, "ABOUT"),
              ],
            ),
          ),

          Expanded(
            child: Row(
              children: [
                buildItem(
                  Colors.red,
                  Colors.black54,
                  Icons.access_alarm,
                  "TIME",
                ),
                buildItem(
                  Colors.orange,
                  Colors.black54,
                  Icons.person,
                  "PRODUCT",
                ),
              ],
            ),
          ),

          Expanded(
            child: Row(
              children: [
                buildItem(
                  Colors.yellow,
                  Colors.black54,
                  Icons.settings,
                  "SETTING",
                ),
                buildItem(
                  Colors.teal,
                  Colors.black54,
                  Icons.exit_to_app,
                  "EXIT",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildItem(
    Color startColor,
    Color endColor,
    IconData icon,
    String text,
  ) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [startColor, endColor]),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white, width: 2),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 6,
                offset: Offset(3, 3),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.white, size: 50),

              const SizedBox(height: 10),

              Text(
                text,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
