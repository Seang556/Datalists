import 'package:flutter/material.dart';

class MyDrawerMenuPage extends StatelessWidget {
  const MyDrawerMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Drawer Menu Page'),
        backgroundColor: Colors.blue,
      ),

      // ================= DRAWER =================
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // ================= HEADER =================
            UserAccountsDrawerHeader(
              accountName: const Text('John Doe'),
              accountEmail: const Text('john@example.com'),

              currentAccountPicture: const CircleAvatar(
                backgroundColor: Colors.deepOrange,
                child: Text(
                  'J',
                  style: TextStyle(
                    fontSize: 24,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              decoration: const BoxDecoration(
                gradient: LinearGradient(colors: [Colors.black, Colors.purple]),
              ),
            ),

            // ================= HOME =================
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/home');
              },
            ),

            // ================= ABOUT =================
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('About'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/about');
              },
            ),

            // ================= SETTING =================
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Setting'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/setting');
              },
            ),

            const Divider(),

            // ================= CONTAINER =================
            ListTile(
              leading: const Icon(Icons.dashboard),
              title: const Text('Container'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/container');
              },
            ),

            // ================= COUNTER =================
            ListTile(
              leading: const Icon(Icons.add_circle),
              title: const Text('Counter'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/counter');
              },
            ),

            // ================= TAB BAR =================
            ListTile(
              leading: const Icon(Icons.tab),
              title: const Text('Tab Bar'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/tapbar');
              },
            ),

            // ================= SLIVER BAR =================
            ListTile(
              leading: const Icon(Icons.view_agenda),
              title: const Text('Sliver Bar'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/sliverbar');
              },
            ),

            // ================= BOTTOM NAVIGATION =================
            ListTile(
              leading: const Icon(Icons.navigation),
              title: const Text('Bottom Navigation'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/bottomnavigation');
              },
            ),

            // ================= BUTTON LAYOUT =================
            ListTile(
              leading: const Icon(Icons.smart_button),
              title: const Text('Button Layout'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/button-layout');
              },
            ),

            // ================= SLIDER BAR =================
            ListTile(
              leading: const Icon(Icons.tune),
              title: const Text('Slider Bar'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/slider-bar');
              },
            ),

            // ================= BUTTON MENU =================
            ListTile(
              leading: const Icon(Icons.menu),
              title: const Text('Button Menu'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/button-menu');
              },
            ),

            // ================= NAVIGATION BAR =================
            ListTile(
              leading: const Icon(Icons.navigation),
              title: const Text('Navigation Bar'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/navigation-bar');
              },
            ),

            // ================= TEXT FIELD / NUMBER GAME =================
            ListTile(
              leading: const Icon(Icons.text_fields),
              title: const Text('Text Field'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/textfield');
              },
            ),
          ],
        ),
      ),

      // ================= BODY =================
      body: const Center(
        child: Text(
          'Welcome to Drawer Menu Page',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
