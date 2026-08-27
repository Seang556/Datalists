import 'package:flutter/material.dart';

class Sliverbarpage extends StatefulWidget {
  const Sliverbarpage({super.key});

  @override
  State<Sliverbarpage> createState() => _SliverbarpageState();
}

class _SliverbarpageState extends State<Sliverbarpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: Colors.red,
            title: const Text("APP SLIVER BAR PAGE"),
            leading: const Icon(Icons.home),
            expandedHeight: 300,
            pinned: true,

            flexibleSpace: const FlexibleSpaceBar(
              background: ColoredBox(color: Colors.red),
            ),
          ),

          buildImage('Img/c2.png'),
          buildImage('Img/c3.png'),
          buildImage('Img/c4.png'),
          buildImage('Img/c6.png'),
          buildImage('Img/c7.png'),
        ],
      ),
    );
  }

  Widget buildImage(String imagePath) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Container(
            height: 400,
            color: Colors.blue[200],

            child: Center(
              child: Container(
                width: 300,
                height: 300,

                decoration: BoxDecoration(
                  color: Colors.blue[200],

                  image: DecorationImage(
                    image: AssetImage(imagePath),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
