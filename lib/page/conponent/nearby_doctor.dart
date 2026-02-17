import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';

class NearbyDoctor extends StatelessWidget {
  const NearbyDoctor({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(nearbyDoctors.length, (index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(
                    image: AssetImage(nearbyDoctors[index].profile),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nearbyDoctors[index].name,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(nearbyDoctors[index].position),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Icon(Ionicons.star, color: Colors.yellow[700], size: 18),
                      Padding(
                        padding: EdgeInsets.only(left: 4, right: 6),
                        child: Text(
                          nearbyDoctors[index].averageReviews.toString(),
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      Text('${nearbyDoctors[index].totalReviews} Reviews'),
                    ],
                  ),
                ],
              ),
            ],
          ),
        );
      },),
    );
  }
}

class DoctorModel {
  final String name;
  final String position;
  final int averageReviews;
  final int totalReviews;
  final String profile;

  DoctorModel({
    required this.name,
    required this.position,
    required this.averageReviews,
    required this.totalReviews,
    required this.profile,
  });
}

List<DoctorModel> nearbyDoctors = [
  DoctorModel(
    name: 'Luke, Holland',
    position: 'General Practitioner',
    averageReviews: 4,
    totalReviews: 230,
    profile: 'assets/doctor_1.jpg',
  ),
  DoctorModel(
    name: 'Sophie Harmon',
    position: 'General Practitioner',
    averageReviews: 2,
    totalReviews: 156,
    profile: 'assets/doctor_2.jpg',
  ),
  DoctorModel(
    name: 'Louise Reid',
    position: 'General Practitioner',
    averageReviews: 3,
    totalReviews: 222,
    profile: 'assets/doctor_3.jpg',
  ),
];
