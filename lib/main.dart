import 'package:flutter/material.dart';
import 'package:gatherings/app/app_providers.dart';
import 'package:gatherings/auth/service/auth_service.dart';
import 'package:gatherings/home/home_page.dart';
import 'package:gatherings/theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    AuthService.initialize();
    return MaterialApp(
      title: 'Tech Gatherings',
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: ThemeMode.system,
      home: AppProviders(
        child: const HomePage(),
      ),
    );
  }
}
