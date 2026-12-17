import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:bcp_app/models/safe_confirm_model.dart';
import 'package:bcp_app/models/need_help_model.dart';

import 'package:bcp_app/pages/00_home_page.dart';
import 'package:bcp_app/pages/01_log_in.dart'; 
import 'package:bcp_app/pages/02_status_page.dart';
import 'package:bcp_app/pages/03_admin_dashboard_page.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => SafeConfirmModel(status: BCPStatus.isSafe)), 
        ChangeNotifierProvider(create: (context) => NeedHelpModel()),
        // Add any other providers you might have
      ],
      // The child of MultiProvider is your main app widget
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BCP Demo Homepage',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurpleAccent),
      ),
      initialRoute: '/0',
      routes: {
        '/0': (context) => const HomePage(), // Add const for better performance
        '/1': (context) => const FormPage(), // Add const
        '/2': (context) => const StatusPage(), // Add const
        '/3': (context) => const AdminDashboardPage(),
        // Make sure you have corresponding imports for all these pages
        // If 01_log_in.dart contains a class named FormPage, that's fine.
        // Otherwise, rename '/1' route to match your login page class name, e.g., LoginPage()
      },
    );
  }
}