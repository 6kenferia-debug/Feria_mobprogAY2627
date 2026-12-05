import 'package:feria_mobprog/constants.dart';
import 'package:feria_mobprog/widgets/custom_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class DetailScreen extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final imagePath = imageUrl.trim();
    final imageIsNetwork =
        imagePath.startsWith('http://') || imagePath.startsWith('https://');
    final profilePath = profileImageUrl.trim();
    final profileIsNetwork =
        profilePath.startsWith('http://') || profilePath.startsWith('https://');

    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text(userName)),
      body: Container(
        color: cardBackground,
        width: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (imagePath.isNotEmpty)
                Image(
                  image: imageIsNetwork
                      ? NetworkImage(imagePath)
                      : AssetImage(imagePath),
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              SizedBox(height: ScreenUtil().setHeight(20)),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    profilePath.isEmpty
                        ? const CircleAvatar(
                            radius: 20,
                            child: Icon(Icons.person),
                          )
                        : CircleAvatar(
                            radius: ScreenUtil().setWidth(20),
                            backgroundImage: profileIsNetwork
                                ? NetworkImage(profilePath)
                                : AssetImage(profilePath),
                          ),
                    SizedBox(width: ScreenUtil().setWidth(10)),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: userName,
                          fontSize: ScreenUtil().setSp(15),
                          color: strongText,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CustomText(
                              text: date,
                              fontSize: ScreenUtil().setSp(12),
                              color: secondaryText,
                            ),
                            SizedBox(width: ScreenUtil().setWidth(3)),
                            Icon(
                              Icons.public,
                              color: secondaryText,
                              size: ScreenUtil().setWidth(18),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if (postContent.isNotEmpty)
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    horizontal: ScreenUtil().setWidth(20),
                    vertical: ScreenUtil().setHeight(12),
                  ),
                  child: CustomText(
                    text: postContent,
                    fontSize: ScreenUtil().setSp(14),
                    color: primaryText,
                  ),
                ),
              SizedBox(height: ScreenUtil().setHeight(15)),
              const Divider(),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: TextButton.icon(
                        onPressed: () {},
                        icon: Icon(
                          Icons.thumb_up_alt_outlined,
                          color: darkPrimary,
                          size: ScreenUtil().setSp(20),
                        ),
                        label: CustomText(
                          text: numOfLikes == 0
                              ? 'Like'
                              : numOfLikes.toString(),
                          fontSize: ScreenUtil().setSp(12),
                          color: darkPrimary,
                        ),
                      ),
                    ),
                    Expanded(
                      child: TextButton.icon(
                        onPressed: () {},
                        icon: Icon(
                          Icons.comment,
                          color: darkPrimary,
                          size: ScreenUtil().setSp(12),
                        ),
                        label: CustomText(
                          text: 'Comment',
                          fontSize: ScreenUtil().setSp(12),
                          color: darkPrimary,
                        ),
                      ),
                    ),
                    Expanded(
                      child: TextButton.icon(
                        onPressed: () {},
                        icon: Icon(
                          Icons.share,
                          color: darkPrimary,
                          size: ScreenUtil().setSp(12),
                        ),
                        label: CustomText(
                          text: 'Share',
                          fontSize: ScreenUtil().setSp(12),
                          color: darkPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
