import 'package:flutter/material.dart';
import 'package:login_register/counter_page.dart';
import 'package:login_register/product_view.dart';
import 'package:login_register/content.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Home'),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () async {
              final prefs = await SharedPreferences.getInstance();
              await prefs.setBool('isLoggedIn', false);
              Navigator.pushReplacementNamed(context, '/');
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Welcome!',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            _MenuButton(
              icon: Icons.add_circle_outline,
              label: 'Counter',
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CounterPage()),
              ),
            ),
            const SizedBox(height: 12),
            _MenuButton(
              icon: Icons.shopping_bag,
              label: 'FakeStore Products',
              color: Colors.blueAccent,
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProductView()),
              ),
            ),
            const SizedBox(height: 12),
            _MenuButton(
              icon: Icons.calendar_today,
              label: 'Attendance',
              color: Colors.green,
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => Content()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? color;
  final VoidCallback onPressed;

  const _MenuButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220,
      child: ElevatedButton(
        style: color != null
            ? ElevatedButton.styleFrom(
                backgroundColor: color,
                foregroundColor: Colors.white,
              )
            : null,
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon),
            const SizedBox(width: 8),
            Text(label),
          ],
        ),
      ),
    );
  }
}
