import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hadjisaid_mobprog/constant.dart';
import 'package:hadjisaid_mobprog/widgets/custom_button.dart';
import 'package:hadjisaid_mobprog/widgets/custom_image.dart';
import 'package:hadjisaid_mobprog/widgets/custom_info.dart';
import 'package:hadjisaid_mobprog/widgets/custom_text.dart';
import 'package:hadjisaid_mobprog/widgets/post_card.dart';
import 'package:material_ui/material_ui.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const _profileName = 'Ed Sheeran';
  static const _profileImage = 'assets/images/kerwin.jpg';

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverToBoxAdapter(child: _buildProfileHeader(context)),
          SliverPersistentHeader(
            pinned: true,
            delegate: _ProfileTabBarDelegate(
              TabBar(
                labelColor: fbPrimary,
                unselectedLabelColor: Colors.grey,
                indicatorColor: fbPrimary,
                tabs: const [
                  Tab(text: 'Posts'),
                  Tab(text: 'About'),
                  Tab(text: 'Photos'),
                ],
              ),
            ),
          ),
        ],
        body: TabBarView(
          children: [_buildPosts(), _buildAbout(), _buildPhotos()],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            SizedBox(
              height: ScreenUtil().setHeight(200),
              width: double.infinity,
              child: const CustomImage(
                imagePath: 'https://picsum.photos/seed/profile_cover/800/400',
                fallbackIcon: Icons.landscape,
              ),
            ),
            Positioned(
              bottom: -ScreenUtil().setHeight(45),
              left: ScreenUtil().setWidth(20),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  CircleAvatar(
                    radius: ScreenUtil().setWidth(50),
                    backgroundColor: Colors.white,
                    child: ClipOval(
                      child: CustomImage(
                        imagePath: _profileImage,
                        width: ScreenUtil().setWidth(92),
                        height: ScreenUtil().setWidth(92),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: CircleAvatar(
                      radius: ScreenUtil().setWidth(15),
                      backgroundColor: Colors.grey.shade300,
                      child: const Icon(
                        Icons.camera_alt,
                        size: 16,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: ScreenUtil().setHeight(55)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(20)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: _profileName,
                fontSize: ScreenUtil().setSp(22),
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
              SizedBox(height: ScreenUtil().setHeight(8)),
              Row(
                children: [
                  CustomText(
                    text: '2.7M',
                    fontSize: ScreenUtil().setSp(15),
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(width: ScreenUtil().setWidth(5)),
                  CustomText(
                    text: 'Followers',
                    fontSize: ScreenUtil().setSp(15),
                    color: Colors.grey,
                  ),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Icon(
                    Icons.circle,
                    size: ScreenUtil().setSp(5),
                    color: Colors.grey,
                  ),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  CustomText(
                    text: '283',
                    fontSize: ScreenUtil().setSp(15),
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(width: ScreenUtil().setWidth(5)),
                  CustomText(
                    text: 'Following',
                    fontSize: ScreenUtil().setSp(15),
                    color: Colors.grey,
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(16)),
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      buttonType: 'filled',
                      buttonName: 'Follow',
                      fontColor: Colors.white,
                      onPressed: () {},
                    ),
                  ),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Expanded(
                    child: CustomButton(
                      buttonName: 'Message',
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPosts() {
    return ListView(
      padding: EdgeInsets.zero,
      children: const [
        PostCard(
          userName: _profileName,
          postContent: 'EK',
          date: 'Today at 10:30 AM',
          numOfLikes: 1200,
          avatarImage: _profileImage,
        ),
        PostCard(
          userName: _profileName,
          postContent: 'Unveiling the secrets of time travel.',
          date: 'Yesterday at 3:45 PM',
          numOfLikes: 850,
          avatarImage: _profileImage,
        ),
        PostCard(
          userName: _profileName,
          postContent: 'Mastering the art of interdimensional travel.',
          date: '2 days ago at 1:15 PM',
          numOfLikes: 950,
          avatarImage: _profileImage,
        ),
      ],
    );
  }

  Widget _buildAbout() {
    return ListView(
      padding: EdgeInsets.zero,
      children: const [
        CustomInfo(
          name: 'Works',
          post: 'Add your workplace',
          description: 'Share your current role or workplace.',
          avatarImage: _profileImage,
        ),
        CustomInfo(
          name: 'Education',
          post: 'Add your education',
          description: 'Share where you studied.',
          avatarImage: _profileImage,
        ),
        CustomInfo(
          name: 'Hobbies',
          post: 'Add your interests',
          description: 'Share the things you enjoy.',
          avatarImage: _profileImage,
        ),
      ],
    );
  }

  Widget _buildPhotos() {
    const photoUrls = [
      'https://picsum.photos/seed/photo1/400/400',
      'https://picsum.photos/seed/photo2/400/400',
      'https://picsum.photos/seed/photo3/400/400',
      'https://picsum.photos/seed/photo4/400/400',
    ];

    return GridView.builder(
      padding: EdgeInsets.all(ScreenUtil().setWidth(20)),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: ScreenUtil().setWidth(10),
        mainAxisSpacing: ScreenUtil().setHeight(10),
      ),
      itemCount: photoUrls.length,
      itemBuilder: (context, index) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(8.r),
          child: CustomImage(
            imagePath: photoUrls[index],
            fit: BoxFit.cover,
            fallbackIcon: Icons.broken_image,
          ),
        );
      },
    );
  }
}

class _ProfileTabBarDelegate extends SliverPersistentHeaderDelegate {
  _ProfileTabBarDelegate(this.tabBar);

  final TabBar tabBar;

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(color: Colors.white, child: tabBar);
  }

  @override
  bool shouldRebuild(covariant _ProfileTabBarDelegate oldDelegate) =>
      oldDelegate.tabBar != tabBar;
}
