import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class Notification extends StatelessWidget {
  const Notification({
    super.key,
    required this.name,
    required this.post,
    required this.description,
  });

  final String name;
  final String post;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      color: Colors.white,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: ScreenUtil().setSp(24),
            backgroundColor: APP_LIGHT_PRIMARY,
            child: Icon(
              Icons.person,
              size: ScreenUtil().setSp(28),
              color: APP_DARK_PRIMARY,
            ),
          ),
          SizedBox(width: ScreenUtil().setWidth(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(18),
                  color: APP_DARK_PRIMARY,
                  fontWeight: FontWeight.w800,
                ),
                SizedBox(height: ScreenUtil().setHeight(2)),
                CustomText(
                  text: 'Posted: $post',
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black87,
                ),
                SizedBox(height: ScreenUtil().setHeight(2)),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black54,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),
          Icon(
            Icons.more_horiz,
            color: APP_SECONDARY,
            size: ScreenUtil().setSp(22),
          ),
        ],
      ),
    );
  }
}