import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final String profileName = 'LeBron Raymone James';
  final String followersCount = '159M';
  final String followingCount = '120';

  Widget _buildPostsTab() {
    const profilePosts = [
      PostData(
        author: 'LeBron Raymone James',
        date: 'December 10',
        content: 'Year 23 mindset: stay ready so you never have to get ready.',
        likes: 48200,
        comments: 3120,
        shares: 1940,
        hasPlaceholder: true,
        imageUrl: 'https://images.unsplash.com/photo-1546519638-68e109498ffc?auto=format&fit=crop&w=800&q=80',
        profileImageUrl: '',
      ),
      PostData(
        author: 'LeBron Raymone James',
        date: 'December 4',
        content: 'Film study and recovery before tip-off.',
        likes: 31500,
        comments: 1480,
        shares: 890,
        hasPlaceholder: false,
        profileImageUrl: '',
      ),
    ];

    return Column(
      children: profilePosts.map((p) => PostCard(post: p)).toList(),
    );
  }

  Widget _buildAboutTab() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ScreenUtil().setHeight(8)),
      child: Column(
        children: [
          const CustomInfo(
            name: 'Plays For',
            post: 'LEBRONBOOK All-Stars',
            description: 'Forward • Akron to Los Angeles',
            imageUrl: '',
          ),
          const CustomInfo(
            name: 'Studied at',
            post: 'National University',
            description: 'Mobile Programming & Hoops Analytics',
            imageUrl: '',
          ),
          CustomInfo(
            name: 'Status',
            post: 'Manila / Court Side',
            description: 'Chasing greatness every season',
            icon: Icon(
              Icons.favorite,
              size: ScreenUtil().setSp(32),
              color: APP_PRIMARY,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPhotosTab() {
    const photos = [
      'https://images.unsplash.com/photo-1546519638-68e109498ffc?auto=format&fit=crop&w=600&q=80',
      'https://images.unsplash.com/photo-1519861531473-9200262188bf?auto=format&fit=crop&w=600&q=80',
      'https://images.unsplash.com/photo-1504450758481-7338eba7524a?auto=format&fit=crop&w=600&q=80',
      'https://images.unsplash.com/photo-1515523110800-9415d13b84a8?auto=format&fit=crop&w=600&q=80',
    ];

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(ScreenUtil().setSp(14)),
      crossAxisCount: 2,
      crossAxisSpacing: ScreenUtil().setWidth(10),
      mainAxisSpacing: ScreenUtil().setHeight(10),
      children: photos
          .map(
            (url) => ClipRRect(
              borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
              child: buildSmartImage(url, fit: BoxFit.cover),
            ),
          )
          .toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: ScreenUtil().setHeight(170),
                    width: double.infinity,
                    color: APP_PRIMARY,
                    child: buildSmartImage(
                      'https://images.unsplash.com/photo-1504450758481-7338eba7524a?auto=format&fit=crop&w=900&q=80',
                      width: double.infinity,
                      height: ScreenUtil().setHeight(170),
                    ),
                  ),
                  Positioned(
                    bottom: -ScreenUtil().setSp(42),
                    left: ScreenUtil().setWidth(16),
                    child: Stack(
                      children: [
                        CircleAvatar(
                          radius: ScreenUtil().setSp(44),
                          backgroundColor: Colors.white,
                          child: ClipOval(
                            child: buildSmartImage(
                              '',
                              width: ScreenUtil().setSp(80),
                              height: ScreenUtil().setSp(80),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: ScreenUtil().setSp(14),
                            backgroundColor: APP_LIGHT_PRIMARY,
                            child: Icon(
                              Icons.camera_alt,
                              size: ScreenUtil().setSp(14),
                              color: APP_DARK_PRIMARY,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(48)),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(16)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: profileName,
                      fontSize: ScreenUtil().setSp(20),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(4)),
                    Row(
                      children: [
                        CustomText(
                          text: followersCount,
                          fontSize: ScreenUtil().setSp(14),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(4)),
                        CustomText(
                          text: 'followers',
                          fontSize: ScreenUtil().setSp(14),
                          color: Colors.grey[600]!,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(8)),
                        Icon(Icons.circle, size: ScreenUtil().setSp(5), color: Colors.grey),
                        SizedBox(width: ScreenUtil().setWidth(8)),
                        CustomText(
                          text: followingCount,
                          fontSize: ScreenUtil().setSp(14),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(4)),
                        CustomText(
                          text: 'following',
                          fontSize: ScreenUtil().setSp(14),
                          color: Colors.grey[600]!,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(12)),
                    Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            buttonType: 'elevated',
                            buttonName: 'Follow',
                            fontColor: Colors.white,
                            backgroundColor: APP_PRIMARY,
                            onPressed: () {},
                          ),
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        Expanded(
                          child: CustomButton(
                            buttonType: 'outlined',
                            buttonName: 'Message',
                            fontColor: APP_DARK_PRIMARY,
                            outlineColor: APP_PRIMARY,
                            onPressed: () {},
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(12)),
              TabBar(
                labelColor: APP_PRIMARY,
                unselectedLabelColor: Colors.grey[600],
                indicatorColor: APP_PRIMARY,
                tabs: const [
                  Tab(text: 'Posts'),
                  Tab(text: 'About'),
                  Tab(text: 'Photos'),
                ],
              ),
              Builder(
                builder: (context) {
                  return AnimatedBuilder(
                    animation: DefaultTabController.of(context).animation!,
                    builder: (context, _) {
                      final current = DefaultTabController.of(context).index;
                      if (current == 1) return _buildAboutTab();
                      if (current == 2) return _buildPhotosTab();
                      return _buildPostsTab();
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}