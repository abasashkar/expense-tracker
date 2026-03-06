import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 30),

            // Profile Picture, Name & Email
            Center(
              child: Column(
                children: [
                  Stack(
                    children: [
                      const CircleAvatar(
                        radius: 50,

                        // replace with your image or asset
                      ),
                      Positioned(
                          bottom: 0,
                          right: 4,
                          child: Container(
                            padding: const EdgeInsets.all(5),
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                          ))
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Leslie Alexander",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  const Text(
                    "leslie@gmail.com",
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // Menu List
            const MenuItem(
                icon: Icons.person, color: Colors.purple, text: "Account Info"),
            const MenuItem(
                icon: Icons.security,
                color: Colors.green,
                text: "Security Code"),
            const MenuItem(
                icon: Icons.lock,
                color: Colors.blueGrey,
                text: "Privacy Policy"),
            const MenuItem(
                icon: Icons.settings, color: Colors.teal, text: "Settings"),
            const MenuItem(
                icon: Icons.logout, color: Colors.red, text: "Logout"),

            const Spacer(),

            // Bottom Navigation + FAB
          ],
        ),
      ),
    );
  }
}

class MenuItem extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String text;

  const MenuItem({
    super.key,
    required this.icon,
    required this.color,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: color.withOpacity(0.2),
        child: Icon(icon, color: color),
      ),
      title: Text(text),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {},
    );
  }
}

class BottomBarWithFAB extends StatelessWidget {
  const BottomBarWithFAB({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        Container(
          height: 60,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Icon(Icons.home, color: Colors.grey),
              Icon(Icons.bar_chart, color: Colors.grey),
              SizedBox(width: 40), // space for FAB
              Icon(Icons.wallet, color: Colors.grey),
              Icon(Icons.person, color: Colors.purple),
            ],
          ),
        ),
        Positioned(
          bottom: 20,
          child: FloatingActionButton(
            onPressed: () {},
            // backgroundColor: Colors.purple,
          ),
        ),
      ],
    );
  }
}
