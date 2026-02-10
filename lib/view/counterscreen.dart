import 'package:example_1/controller/counterProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Theme Provider"),
        actions: [
          Switch(
            value: themeProvider.isDark,
            onChanged: (value) {
              themeProvider.toggleTheme();
            },
          ),
        ],
      ),
      body: Center(
        child: Text(
          themeProvider.isDark ? "Dark Mode 🌙" : "Light Mode ☀️",
          style: const TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}
