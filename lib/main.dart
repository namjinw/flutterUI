import 'package:flutter/material.dart';
import 'package:musicvideo/core/app.dart';
import 'package:musicvideo/page/home.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await AppCore.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomeScreen(),
    );
  }
}