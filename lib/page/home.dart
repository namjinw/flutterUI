import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:musicvideo/core/app.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Timer? timer;
  final ValueNotifier<bool> updater = ValueNotifier(false);
  final starTime = AppCore.start;

  @override
  void initState() {
    timer = Timer.periodic(Duration(milliseconds: 1000), (timer) {
      updater.value = !updater.value;
    });
    super.initState();
  }

  @override
  void dispose() {
    timer?.cancel();
    timer = null;
    updater.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: content());
  }

  Widget content() => SafeArea(
    child: Column(
      mainAxisAlignment: .center,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Container(
            height: 150,
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: .circular(12),
            ),
            alignment: .center,
            child: ValueListenableBuilder(
              valueListenable: updater,
              builder: (context, value, child) {
                DateTime now = DateTime.now();

                String hour = (now.difference(starTime).inHours % 24)
                    .toString()
                    .padLeft(2, '0');
                String minute = (now.difference(starTime).inMinutes % 60)
                    .toString()
                    .padLeft(2, '0');
                String second = (now.difference(starTime).inSeconds % 60)
                    .toString()
                    .padLeft(2, '0');

                return Text(
                  '$hour : $minute : $second',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 48,
                    fontWeight: .bold,
                  ),
                );
              },
            ),
          ),
        ),
      ],
    ),
  );
}
