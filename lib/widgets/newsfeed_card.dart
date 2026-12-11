import 'package:material_ui/material_ui.dart';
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
    this.imageUrl,
  });

  final String author;
  final String date;
  final String content;
  final int likes;
  final int comments;
  final int shares;
  final bool hasPlaceholder;
  final String? imageUrl;
}

class NewsfeedCard extends StatelessWidget {
  const NewsfeedCard({super.key, required this.post});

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
                CircleAvatar(
                  radius: ScreenUtil().setSp(20),
                  backgroundColor: APP_LIGHT_PRIMARY,
                  child: Icon(
                    Icons.sports_basketball,
                    color: APP_PRIMARY,
                    size: ScreenUtil().setSp(22),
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
                child: Container(
                  height: ScreenUtil().setHeight(190),
                  width: double.infinity,
                  color: APP_LIGHT_PRIMARY,
                  child: post.imageUrl != null
                      ? Image.network(
                          post.imageUrl!,
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          },
                          errorBuilder: (context, error, stackTrace) {
                            return Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.sports_basketball,
                                  size: ScreenUtil().setSp(42),
                                  color: APP_PRIMARY,
                                ),
                                SizedBox(height: ScreenUtil().setHeight(6)),
                                CustomText(
                                  text: 'Basketball Highlight',
                                  fontSize: ScreenUtil().setSp(13),
                                  color: APP_DARK_PRIMARY,
                                ),
                              ],
                            );
                          },
                        )
                      : Icon(
                          Icons.image_outlined,
                          size: ScreenUtil().setSp(42),
                          color: APP_PRIMARY,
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