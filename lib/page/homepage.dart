import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';
import 'package:makeui1/page/conponent/Health_needs.dart';
import 'package:makeui1/page/conponent/nearby_doctor.dart';
import 'package:makeui1/page/conponent/upcoming_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

// 'const' 왜 쓸까? => 기존 객체 재사용
// 화면이 바뀔 때마다 위젯을 새로 만듬
// const => 컴파일 타임에 확정 되는 불변 객체 생성 => 재사용
// 값이 절대 변하지 않는 위젯 → 무조건 const
// 즉 성능 최적화를 위해 선언

// 컴파일 타임
// - 앱을 빌드하는 순간
// - 컴파일 타임 → "미리 정해진 값"

// 런타임
// - 앱이 폰에서 실행되는 순간
// - 런타임 → "사용하다가 정해지는 값"

// const 쓸때
// Theme.of(context) <= 이런식으로 함수 들어간 건 X
// => 컴파일 전 값이 확정 되어야함

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Hi, Jane'),
            Text(
              'How are you feeling today?',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Ionicons.notifications_outline),
          ),
          IconButton(onPressed: () {}, icon: Icon(Ionicons.search_outline)),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          const UpcomingCard(),
          const SizedBox(height: 20),
          Text(
            'Health Needs',
            style: Theme.of(context).textTheme.headlineSmall,
          ),

          const SizedBox(height: 15),

          const HealthNeeds(),
          const SizedBox(height: 15),

          Text(
            'Nearby Doctor',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 15,),
          const NearbyDoctor()

        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: true,
        showUnselectedLabels: false,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Ionicons.home_outline),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Ionicons.calendar_outline),
            label: 'Calendar',
          ),
          BottomNavigationBarItem(
            icon: Icon(Ionicons.chatbox_ellipses_outline),
            label: 'Chats',
          ),
          BottomNavigationBarItem(
            icon: Icon(Ionicons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
