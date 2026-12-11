import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class PostData {
  const PostData({
    required this.author,
    required this.date,
    required this.content,
    required this.likes,
    required this.comments,
    required this.shares,
    required this.hasPlaceholder,
    this.imageUrl = '',
    this.profileImageUrl = '',
  });

  final String author;
  final String date;
  final String content;
  final int likes;
  final int comments;
  final int shares;
  final bool hasPlaceholder;
  final String imageUrl;
  final String profileImageUrl;
}

Widget buildSmartImage(
  String path, {
  double? width,
  double? height,
  BoxFit fit = BoxFit.cover,
  IconData fallbackIcon = Icons.sports_basketball,
}) {
  final trimmed = path.trim();
  if (trimmed.isEmpty) {
    return Container(
      width: width,
      height: height,
      color: APP_LIGHT_PRIMARY,
      alignment: Alignment.center,
      child: Icon(fallbackIcon, color: APP_PRIMARY, size: ScreenUtil().setSp(32)),
    );
  }

  final isNetwork = trimmed.startsWith('http://') || trimmed.startsWith('https://');
  if (isNetwork) {
    return Image.network(
      trimmed,
      width: width,
      height: height,
      fit: fit,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return Container(
          width: width,
          height: height,
          color: APP_LIGHT_PRIMARY,
          alignment: Alignment.center,
          child: const CircularProgressIndicator(),
        );
      },
      errorBuilder: (_, __, ___) => Container(
        width: width,
        height: height,
        color: APP_LIGHT_PRIMARY,
        alignment: Alignment.center,
        child: Icon(fallbackIcon, color: APP_PRIMARY, size: ScreenUtil().setSp(32)),
      ),
    );
  }

  return Image.asset(
    trimmed,
    width: width,
    height: height,
    fit: fit,
    errorBuilder: (_, __, ___) => Container(
      width: width,
      height: height,
      color: APP_LIGHT_PRIMARY,
      alignment: Alignment.center,
      child: Icon(fallbackIcon, color: APP_PRIMARY, size: ScreenUtil().setSp(32)),
    ),
  );
}

class PostCard extends StatelessWidget {
  const PostCard({super.key, required this.post});

  final PostData post;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(
        horizontal: ScreenUtil().setWidth(12),
        vertical: ScreenUtil().setHeight(6),
      ),
      color: Colors.white,
      elevation: 1.5,
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(14)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipOval(
                  child: buildSmartImage(
                    post.profileImageUrl,
                    width: ScreenUtil().setSp(40),
                    height: ScreenUtil().setSp(40),
                    fallbackIcon: Icons.sports_basketball,
                  ),
                ),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: post.author,
                        fontSize: ScreenUtil().setSp(16),
                        color: APP_DARK_PRIMARY,
                        fontWeight: FontWeight.bold,
                      ),
                      CustomText(
                        text: post.date,
                        fontSize: ScreenUtil().setSp(12),
                        color: Colors.grey[600]!,
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(10)),
            CustomText(
              text: post.content,
              fontSize: ScreenUtil().setSp(14),
              color: Colors.black87,
            ),
            if (post.hasPlaceholder) ...[
              SizedBox(height: ScreenUtil().setHeight(10)),
              ClipRRect(
                borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
                child: SizedBox(
                  height: ScreenUtil().setHeight(190),
                  width: double.infinity,
                  child: buildSmartImage(
                    post.imageUrl,
                    width: double.infinity,
                    height: ScreenUtil().setHeight(190),
                  ),
                ),
              ),
            ],
            SizedBox(height: ScreenUtil().setHeight(12)),
            const Divider(height: 1),
            SizedBox(height: ScreenUtil().setHeight(8)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.thumb_up_alt_outlined,
                      size: ScreenUtil().setSp(18),
                      color: APP_PRIMARY,
                    ),
                    SizedBox(width: ScreenUtil().setWidth(4)),
                    CustomText(
                      text: '${post.likes}',
                      fontSize: ScreenUtil().setSp(13),
                      color: Colors.black87,
                    ),
                  ],
                ),
                CustomText(
                  text: '${post.comments} Comments',
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black54,
                ),
                CustomText(
                  text: '${post.shares} Shares',
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black54,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}