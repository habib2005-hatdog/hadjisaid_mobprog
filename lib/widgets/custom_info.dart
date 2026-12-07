import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hadjisaid_mobprog/screens/detail_screen.dart';
import 'package:hadjisaid_mobprog/widgets/custom_image.dart';
import 'package:hadjisaid_mobprog/widgets/custom_text.dart';
import 'package:material_ui/material_ui.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage,
  });

  final String name;
  final String post;
  final String description;
  final String? avatarImage;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(
              userName: name,
              postContent: post,
              date: ' ',
              numOfLikes: 0,
              imageUrl: '',
              profileImageUrl: avatarImage ?? '',
            ),
          ),
        );
      },
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(15)),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              child: ClipOval(
                child: CustomImage(
                  imagePath: avatarImage,
                  width: ScreenUtil().setWidth(40),
                  height: ScreenUtil().setWidth(40),
                ),
              ),
            ),
            SizedBox(width: ScreenUtil().setWidth(10)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: ScreenUtil().setSp(16),
                    color: Colors.black,
                    fontWeight: FontWeight.w700,
                  ),
                  CustomText(
                    text: post,
                    fontSize: ScreenUtil().setSp(14),
                    color: Colors.black,
                  ),
                  CustomText(
                    text: description,
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.black54,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
