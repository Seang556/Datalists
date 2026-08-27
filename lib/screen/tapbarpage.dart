import 'package:flutter/material.dart';

class TapBarPage extends StatefulWidget {
  const TapBarPage({super.key});

  @override
  State<TapBarPage> createState() => TapBarPageState();
}

class TapBarPageState extends State<TapBarPage> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,

      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,

          title: const Text("APP TAB BAR"),

          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.home), text: "Home"),

              Tab(icon: Icon(Icons.shopping_bag), text: "Shopping"),

              Tab(icon: Icon(Icons.exit_to_app), text: "Exit"),
            ],
          ),
        ),

        body: const TabBarView(
          children: [
            Center(
              child: Text(
                "Home",
                style: TextStyle(
                  fontSize: 60,
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            Center(
              child: Text(
                "Shopping",
                style: TextStyle(
                  fontSize: 60,
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            Center(
              child: Text(
                "Exit",
                style: TextStyle(
                  fontSize: 60,
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
