import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/notification.dart' as notif;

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
    },
    {
      'name': 'Stephen Curry',
      'post': 'Logo Three-Pointer',
      'description': 'Commented: "Splash! Nothing but net."',
    },
    {
      'name': 'Kevin Durant',
      'post': 'Midrange Pull-Up',
      'description': 'Shared your post to their story.',
    },
    {
      'name': 'Giannis Antetokounmpo',
      'post': 'Fastbreak Eurostep',
      'description': 'Liked your post on LEBRONBOOK.',
    },
    {
      'name': 'Luka Doncic',
      'post': 'Step-Back Game Winner',
      'description': 'Commented: "Too easy!"',
    },
    {
      'name': 'Nikola Jokic',
      'post': 'No-Look Full-Court Assist',
      'description': 'Reacted to your recent highlight.',
    },
    {
      'name': 'Jayson Tatum',
      'post': 'Sidestep Three',
      'description': 'Liked and shared your post.',
    },
    {
      'name': 'Anthony Edwards',
      'post': 'Poster Dunk Alert',
      'description': 'Mentioned you in a game-day thread.',
    },
    {
      'name': 'Victor Wembanyama',
      'post': 'Putback Slam',
      'description': 'Liked your status update.',
    },
    {
      'name': 'Shai Gilgeous-Alexander',
      'post': 'Clutch Baseline Jumper',
      'description': 'Commented: "Smooth footwork."',
    },
    {
      'name': 'Kyrie Irving',
      'post': 'Jelly Layup Package',
      'description': 'Liked your basketball breakdown.',
    },
    {
      'name': 'Anthony Davis',
      'post': 'Alley-Oop Finish',
      'description': 'Tagged you in a Lakers practice photo.',
    },
    {
      'name': 'Kawhi Leonard',
      'post': 'Lockdown Perimeter Defense',
      'description': 'Liked your post.',
    },
    {
      'name': 'Jimmy Butler',
      'post': 'Playoff Intensity',
      'description': 'Commented: "Big Face Coffee approved."',
    },
    {
      'name': 'Damian Lillard',
      'post': 'Dame Time Deep Three',
      'description': 'Shared your post with followers.',
    },
    {
      'name': 'Devin Booker',
      'post': '70-Point Throwback',
      'description': 'Liked your training update.',
    },
    {
      'name': 'Ja Morant',
      'post': '360 Windmill Jam',
      'description': 'Reacted to your highlight reel.',
    },
    {
      'name': 'Donovan Mitchell',
      'post': 'Explosive First Step',
      'description': 'Commented: "Let\'s get to work!"',
    },
    {
      'name': 'Jalen Brunson',
      'post': 'Fourth Quarter Takeover',
      'description': 'Liked your post on LEBRONBOOK.',
    },
    {
      'name': 'Tyrese Haliburton',
      'post': 'Behind-the-Back Dime',
      'description': 'Mentioned you in a postgame recap.',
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
          return notif.Notification(
            name: item['name']!,
            post: item['post']!,
            description: item['description']!,
          );
        },
      ),
    );
  }
}