import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HealthNeeds extends StatelessWidget {
  const HealthNeeds({super.key});


  @override
  Widget build(BuildContext context) {

    List<CustomIcon> customIcon = [
      CustomIcon(icon: 'assets/appointment.png', name: 'Appointment'),
      CustomIcon(icon: 'assets/hospital.png', name: 'Hospital'),
      CustomIcon(icon: 'assets/virus.png', name: 'Covid-19'),
      CustomIcon(icon: 'assets/more.png', name: 'More'),
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        ...List.generate(customIcon.length, (index) {
          return Column(
            children: [
              Container(
                width: 60,
                height: 60,
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Theme.of(
                    context,
                  ).colorScheme.primaryContainer.withOpacity(0.4),
                ),
                child: Image.asset(customIcon[index].icon),
              ),
              const SizedBox(height: 6),
              Text(customIcon[index].name),
            ],
          );
        }),
      ],
    );
  }
}

class CustomIcon {
  final String icon;
  final String name;

  CustomIcon({required this.icon, required this.name});
}
