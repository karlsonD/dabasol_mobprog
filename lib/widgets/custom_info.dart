import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';
import 'post_card.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl = '',
    this.icon,
  });

  final String name;
  final String post;
  final String description;
  final String imageUrl;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: icon ??
          ClipOval(
            child: buildSmartImage(
              imageUrl,
              width: ScreenUtil().setSp(44),
              height: ScreenUtil().setSp(44),
              fallbackIcon: Icons.person,
            ),
          ),
      title: CustomText(
        text: '$name • $post',
        fontSize: ScreenUtil().setSp(15),
        color: APP_DARK_PRIMARY,
        fontWeight: FontWeight.bold,
      ),
      subtitle: CustomText(
        text: description,
        fontSize: ScreenUtil().setSp(13),
        color: Colors.black87,
      ),
    );
  }
}