import 'package:feria_mobprog/constants.dart';
import 'package:feria_mobprog/widgets/custom_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
  bool _isLiked = false;
  late int _likeCount;

  @override
  void initState() {
    super.initState();
    _likeCount = widget.numOfLikes;
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      _likeCount += _isLiked ? 1 : -1;
      if (_likeCount < 0) _likeCount = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final imagePath = widget.imageUrl.trim();
    final imageIsNetwork =
        imagePath.startsWith('http://') || imagePath.startsWith('https://');
    final profilePath = widget.profileImageUrl.trim();
    final profileIsNetwork =
        profilePath.startsWith('http://') || profilePath.startsWith('https://');

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(widget.userName),
        backgroundColor: cardBackground,
        elevation: 0,
      ),
      body: Container(
        color: appBackground,
        width: double.infinity,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: cardBackground,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: borderColor),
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
                          text: widget.userName,
                          fontSize: ScreenUtil().setSp(15),
                          color: strongText,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CustomText(
                              text: widget.date,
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
              if (imagePath.isNotEmpty) ...[
                SizedBox(height: ScreenUtil().setHeight(12)),
                ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Image(
                    image: imageIsNetwork
                        ? NetworkImage(imagePath)
                        : AssetImage(imagePath),
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
              if (widget.postContent.isNotEmpty) ...[
                SizedBox(height: ScreenUtil().setHeight(12)),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: cardBackground,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: borderColor),
                  ),
                  child: CustomText(
                    text: widget.postContent,
                    fontSize: ScreenUtil().setSp(14),
                    color: primaryText,
                  ),
                ),
              ],
              SizedBox(height: ScreenUtil().setHeight(16)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: cardBackground,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: borderColor),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: TextButton.icon(
                        onPressed: _toggleLike,
                        icon: Icon(
                          _isLiked
                              ? Icons.thumb_up_rounded
                              : Icons.thumb_up_alt_outlined,
                          color: _isLiked ? primary : darkPrimary,
                          size: ScreenUtil().setSp(20),
                        ),
                        label: CustomText(
                          text: _likeCount == 0
                              ? 'Like'
                              : _likeCount.toString(),
                          fontSize: ScreenUtil().setSp(12),
                          color: _isLiked ? primary : darkPrimary,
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
