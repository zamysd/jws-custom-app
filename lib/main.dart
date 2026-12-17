import 'package:flutter/material.dart';
import 'features/debug/presentation/jws_debug_page.dart';

void main() {
  runApp(const JwsApp());
}

class JwsApp extends StatelessWidget {
  const JwsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'JWS Custom',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      themeMode: ThemeMode.system,
      home: const JwsDebugPage(),
    );
  }
}
