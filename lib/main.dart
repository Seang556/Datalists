import 'package:flutter/material.dart';

// ================= PAGES =================
import 'package:myappit/pages/home.dart';
import 'package:myappit/pages/about.dart';
import 'package:myappit/pages/setting.dart';

// ================= SCREEN =================
import 'package:myappit/screen/drawermenupage.dart';
import 'package:myappit/screen/counter.dart';
import 'package:myappit/screen/containerpage.dart';
import 'package:myappit/screen/tapbarpage.dart';
import 'package:myappit/screen/sliverbarpage.dart';
import 'package:myappit/screen/bottomnavigationpage.dart';
import 'package:myappit/screen/textfieldpage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'My Flutter App',

      initialRoute: '/',

      routes: {
        // ================= DRAWER =================
        '/': (context) => const MyDrawerMenuPage(),

        // ================= HOME =================
        '/home': (context) => const HomePage(),

        // ================= ABOUT =================
        '/about': (context) => const AboutPage(),

        // ================= SETTING =================
        '/setting': (context) => const SettingPage(),

        // ================= COUNTER =================
        '/counter': (context) => const CounterPage(),

        // ================= CONTAINER =================
        '/container': (context) => const MyContainerPage(),

        // ================= TAB BAR =================
        '/tapbar': (context) => const TapBarPage(),

        // ================= SLIVER BAR =================
        '/sliverbar': (context) => const Sliverbarpage(),

        // ================= BOTTOM NAVIGATION =================
        '/bottomnavigation': (context) => const BottomNavigationPage(),

        // ================= TEXT FIELD =================
        '/textfield': (context) => const ButtonPages(),

        // ================= BUTTON LAYOUT =================
        '/button-layout': (context) => const SimplePage(
          title: 'Button Layout',
          icon: Icons.smart_button,
          color: Colors.blue,
        ),

        // ================= SLIDER BAR =================
        '/slider-bar': (context) => const SimplePage(
          title: 'Slider Bar',
          icon: Icons.tune,
          color: Colors.green,
        ),

        // ================= BUTTON MENU =================
        '/button-menu': (context) => const SimplePage(
          title: 'Button Menu',
          icon: Icons.menu,
          color: Colors.orange,
        ),

        // ================= NAVIGATION BAR =================
        '/navigation-bar': (context) => const SimplePage(
          title: 'Navigation Bar',
          icon: Icons.navigation,
          color: Colors.purple,
        ),
      },
    );
  }
}

// ======================================================
// SIMPLE PAGE
// ======================================================

class SimplePage extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;

  const SimplePage({
    super.key,
    required this.title,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: color,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 100, color: color),

            const SizedBox(height: 20),

            Text(
              title,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),

            const SizedBox(height: 10),

            const Text('This is a Simple Page', style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
