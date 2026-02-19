import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:timer/page/mainTimer.dart';

class TimerPage extends StatefulWidget {
  const TimerPage({super.key});

  @override
  State<TimerPage> createState() => _TimerPageState();
}

class _TimerPageState extends State<TimerPage> {
  int timerLeft(int h, int m, int s) => h * 3600 + m * 60 + s;

  String showTime(int totalTime) {
    // int h = totalTime ~/ 3600; // " ~/ " 몫만 남기고 나머지(소수 포함)를 버리는 “정수 나눗셈
    // // 총 시간을 한 시간으로 나눠 몫빼고 소수점 버리기
    // int m =
    //     (totalTime % 3600) ~/ 60; // 총 시간을 한 시간()으로 나눈 나머지 값을 60으로 나눠 몫 빼고 버리기
    // int s = totalTime % 60; //
    //
    // return '${h.toString().padLeft(2, '0')}:'
    //     '${m.toString().padLeft(2, '0')}:'
    //     '${s.toString().padLeft(2, '0')}';

    final d = Duration(seconds: totalTime);

    // String two(int n) => n.toString().padLeft(2, '0');
    // return '${two(d.inHours)}:${two(d.inMinutes % 60)}:${two(d.inSeconds % 60)}';

    final DateTime time = DateTime(0).add(d);
    return DateFormat('HH:mm:ss').format(time);
  }

  int nowTime = 100;
  bool start = false;
  int maxint = 0;

  void startTimer(int h, int m, int s) {
    if (start) return;

    nowTime = timerLeft(h, m, s);
    maxint = nowTime;
    start = true;

    Timer.periodic(Duration(seconds: 1), (timer) {
      if (nowTime > 0) {
        setState(() {
          nowTime--;
        });
      } else {
        timer.cancel();
        start = false;
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = (maxint <= 0) ? 0.0 : (nowTime / maxint).clamp(0.0, 1.0);

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 200,
                  height: 200,
                  child: CircularProgressIndicator(
                    value: maxint <= 0 ? null : progress,
                    strokeWidth: 22,
                  ),
                ),
                Text(
                  nowTime == 0 ? 'DONE' : showTime(nowTime),
                  style: TextStyle(fontSize: 30),
                ),
              ],
            ),
            FilledButton(
              onPressed: () {
                startTimer(0, 1, 2);
              },
              child: Text('S T A R T', style: TextStyle(color: Colors.white)),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => MainTimerPage()),
                  (route) => false,
                );
              },
              child: Text('S T A R T', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
