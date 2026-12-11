import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_info.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<Map<String, String>> _notifications = const [
    {
      'name': 'LeBron James',
      'post': 'Chasedown Block Highlight',
      'description': 'Liked your post and tagged you in a workout clip.',
      'imageUrl': '',
    },
    {
      'name': 'Stephen Curry',
      'post': 'Logo Three-Pointer',
      'description': 'Commented: "Splash! Nothing but net."',
      'imageUrl': '',
    },
    {
      'name': 'Kevin Durant',
      'post': 'Midrange Pull-Up',
      'description': 'Shared your post to their story.',
      'imageUrl': '',
    },
    {
      'name': 'Giannis Antetokounmpo',
      'post': 'Fastbreak Eurostep',
      'description': 'Liked your post on LEBRONBOOK.',
      'imageUrl': '',
    },
    {
      'name': 'Luka Doncic',
      'post': 'Step-Back Game Winner',
      'description': 'Commented: "Too easy!"',
      'imageUrl': '',
    },
    {
      'name': 'Nikola Jokic',
      'post': 'No-Look Full-Court Assist',
      'description': 'Reacted to your recent highlight.',
      'imageUrl': '',
    },
    {
      'name': 'Jayson Tatum',
      'post': 'Sidestep Three',
      'description': 'Liked and shared your post.',
      'imageUrl': '',
    },
    {
      'name': 'Anthony Edwards',
      'post': 'Poster Dunk Alert',
      'description': 'Mentioned you in a game-day thread.',
      'imageUrl': '',
    },
    {
      'name': 'Victor Wembanyama',
      'post': 'Putback Slam',
      'description': 'Liked your status update.',
      'imageUrl': '',
    },
    {
      'name': 'Shai Gilgeous-Alexander',
      'post': 'Clutch Baseline Jumper',
      'description': 'Commented: "Smooth footwork."',
      'imageUrl': '',
    },
    {
      'name': 'Kyrie Irving',
      'post': 'Jelly Layup Package',
      'description': 'Liked your basketball breakdown.',
      'imageUrl': '',
    },
    {
      'name': 'Anthony Davis',
      'post': 'Alley-Oop Finish',
      'description': 'Tagged you in a Lakers practice photo.',
      'imageUrl': '',
    },
    {
      'name': 'Kawhi Leonard',
      'post': 'Lockdown Perimeter Defense',
      'description': 'Liked your post.',
      'imageUrl': '',
    },
    {
      'name': 'Jimmy Butler',
      'post': 'Playoff Intensity',
      'description': 'Commented: "Big Face Coffee approved."',
      'imageUrl': '',
    },
    {
      'name': 'Damian Lillard',
      'post': 'Dame Time Deep Three',
      'description': 'Shared your post with followers.',
      'imageUrl': '',
    },
    {
      'name': 'Devin Booker',
      'post': '70-Point Throwback',
      'description': 'Liked your training update.',
      'imageUrl': '',
    },
    {
      'name': 'Ja Morant',
      'post': '360 Windmill Jam',
      'description': 'Reacted to your highlight reel.',
      'imageUrl': '',
    },
    {
      'name': 'Donovan Mitchell',
      'post': 'Explosive First Step',
      'description': 'Commented: "Let\'s get to work!"',
      'imageUrl': '',
    },
    {
      'name': 'Jalen Brunson',
      'post': 'Fourth Quarter Takeover',
      'description': 'Liked your post on LEBRONBOOK.',
      'imageUrl': '',
    },
    {
      'name': 'Tyrese Haliburton',
      'post': 'Behind-the-Back Dime',
      'description': 'Mentioned you in a postgame recap.',
      'imageUrl': '',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: _notifications.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return CustomInfo(
            name: item['name']!,
            post: item['post']!,
            description: item['description']!,
            imageUrl: item['imageUrl'] ?? '',
          );
        },
      ),
    );
  }
}
