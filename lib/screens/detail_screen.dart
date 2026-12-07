import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hadjisaid_mobprog/widgets/custom_image.dart';
import 'package:hadjisaid_mobprog/widgets/custom_text.dart';
import 'package:material_ui/material_ui.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.imageUrl,
    required this.profileImageUrl,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int _numOfLikes;

  @override
  void initState() {
    super.initState();
    _numOfLikes = widget.numOfLikes;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          Navigator.pop(context, _numOfLikes);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () => Navigator.pop(context, _numOfLikes),
            icon: const Icon(Icons.arrow_back),
          ),
          centerTitle: true,
          title: CustomText(
            text: widget.userName,
            fontSize: ScreenUtil().setSp(20),
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        body: Container(
          color: Colors.white,
          height: ScreenUtil().screenHeight,
          child: SingleChildScrollView(
            child: Column(
              children: [
                if (widget.imageUrl.isNotEmpty)
                  CustomImage(
                    imagePath: widget.imageUrl,
                    width: double.infinity,
                    height: ScreenUtil().setHeight(250),
                  ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: ScreenUtil().setWidth(20),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: ScreenUtil().setWidth(18),
                        child: ClipOval(
                          child: CustomImage(
                            imagePath: widget.profileImageUrl,
                            width: ScreenUtil().setWidth(36),
                            height: ScreenUtil().setWidth(36),
                          ),
                        ),
                      ),
                      SizedBox(width: ScreenUtil().setWidth(10)),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: widget.userName,
                            fontSize: ScreenUtil().setSp(15),
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              CustomText(
                                text: widget.date,
                                fontSize: ScreenUtil().setSp(12),
                                color: Colors.grey,
                              ),
                              SizedBox(width: ScreenUtil().setWidth(3)),
                              Icon(
                                Icons.public,
                                color: Colors.grey,
                                size: ScreenUtil().setSp(12),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ScreenUtil().setHeight(15)),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: ScreenUtil().setWidth(20),
                  ),
                  alignment: Alignment.centerLeft,
                  child: CustomText(
                    text: widget.postContent,
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: ScreenUtil().setHeight(15)),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: ScreenUtil().setWidth(20),
                  ),
                  alignment: Alignment.centerLeft,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton.icon(
                        onPressed: () {
                          setState(() {
                            _numOfLikes++;
                          });
                        },
                        icon: const Icon(
                          Icons.thumb_up_alt_outlined,
                          color: Colors.grey,
                        ),
                        label: CustomText(
                          text: _numOfLikes.toString(),
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                      TextButton.icon(
                        onPressed: null,
                        icon: Icon(Icons.comment, color: Colors.grey),
                        label: CustomText(
                          text: 'Comment',
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                      TextButton.icon(
                        onPressed: null,
                        icon: Icon(Icons.share, color: Colors.grey),
                        label: CustomText(
                          text: 'Share',
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
