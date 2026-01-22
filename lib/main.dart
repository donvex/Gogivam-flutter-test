import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'pages/dashboard/dasboard-page.dart';
import 'pages/dashboard/riverpod_dashboard_page.dart';

void main() {
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gogivam test flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // Use the Riverpod-powered dashboard page
      home: const RiverpodDashboardPage(),
      // Original dashboard page still available
      routes: {
        '/original': (context) => const DashboardPage(),
        '/riverpod': (context) => const RiverpodDashboardPage(),
      },
    );
  }
}
