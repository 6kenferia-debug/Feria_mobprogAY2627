import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:feria_mobprog/constants.dart';
import 'package:feria_mobprog/widgets/custom_text.dart';
import 'package:feria_mobprog/widgets/profile_avatar.dart';
import 'package:material_ui/material_ui.dart';

class NewsfeedCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int? numOfLikes;
  final bool? hasImages;
  final String? imageAssetPath;
  final String? imageNetworkPath;
  final String? profileImagePath;
  const NewsfeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes,
    this.hasImages,
    this.imageAssetPath,
    this.imageNetworkPath,
    this.profileImagePath,
  });

  @override
  State<NewsfeedCard> createState() => _NewsfeedCardState();
}

class _NewsfeedCardState extends State<NewsfeedCard> {
  bool _isLiked = false;
  late int _likeCount;

  @override
  void initState() {
    super.initState();
    _likeCount = widget.numOfLikes ?? 0;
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
    final screenUtilSp = ScreenUtil().setSp(12);
    final screenUtilWidth = ScreenUtil().setWidth(12);
    final screenUtilFontUserNameSize = ScreenUtil().setSp(15);
    final screenUtilIconSize = ScreenUtil().setSp(18);
    final mediaPath = widget.imageNetworkPath?.trim().isNotEmpty == true
        ? widget.imageNetworkPath!.trim()
        : widget.imageAssetPath?.trim() ?? '';
    final mediaIsNetwork =
        mediaPath.startsWith('http://') || mediaPath.startsWith('https://');

    return Card(
      margin: EdgeInsets.fromLTRB(
        screenUtilWidth,
        ScreenUtil().setHeight(6),
        screenUtilWidth,
        ScreenUtil().setHeight(6),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: EdgeInsets.all(screenUtilSp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                ProfileAvatar(
                  imagePath: widget.profileImagePath,
                  radius: ScreenUtil().setSp(21),
                ),
                SizedBox(width: screenUtilWidth),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: widget.userName,
                        fontSize: screenUtilFontUserNameSize,
                        color: strongText,
                        fontWeight: FontWeight.w700,
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Flexible(
                            child: CustomText(
                              text: widget.date,
                              fontSize: ScreenUtil().setSp(12),
                              color: secondaryText,
                            ),
                          ),
                          SizedBox(width: ScreenUtil().setWidth(4)),
                          Icon(
                            Icons.public_rounded,
                            color: secondaryText,
                            size: ScreenUtil().setSp(14),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Post options',
                  onPressed: () {},
                  icon: const Icon(Icons.more_horiz_rounded),
                  color: secondaryText,
                ),
              ],
            ),
            if (widget.postContent.isNotEmpty) ...[
              SizedBox(height: ScreenUtil().setHeight(12)),
              CustomText(
                text: widget.postContent,
                fontSize: ScreenUtil().setSp(14),
                color: primaryText,
              ),
            ],
            if (widget.hasImages == true) ...[
              SizedBox(height: ScreenUtil().setHeight(12)),
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: AspectRatio(
                  aspectRatio: 16 / 10,
                  child: mediaPath.isEmpty
                      ? Container(
                          color: subtleBackground,
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.image_not_supported_outlined,
                            color: secondaryText,
                            size: 36,
                          ),
                        )
                      : Image(
                          image: mediaIsNetwork
                              ? NetworkImage(mediaPath)
                              : AssetImage(mediaPath),
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => Container(
                            color: subtleBackground,
                            alignment: Alignment.center,
                            child: const Icon(
                              Icons.broken_image_outlined,
                              color: secondaryText,
                              size: 36,
                            ),
                          ),
                        ),
                ),
              ),
            ],
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextButton.icon(
                    onPressed: _toggleLike,
                    style: TextButton.styleFrom(
                      foregroundColor: _isLiked ? primary : darkPrimary,
                    ),
                    icon: Icon(
                      _isLiked
                          ? Icons.thumb_up_rounded
                          : Icons.thumb_up_outlined,
                      size: screenUtilIconSize,
                    ),
                    label: Text(
                      _likeCount == 0 ? 'Like' : '$_likeCount',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                Expanded(
                  child: TextButton.icon(
                    onPressed: () {},
                    style: TextButton.styleFrom(foregroundColor: darkPrimary),
                    icon: Icon(
                      Icons.chat_bubble_outline_rounded,
                      size: screenUtilIconSize,
                    ),
                    label: const Text(
                      'Comment',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                Expanded(
                  child: TextButton.icon(
                    onPressed: () {},
                    style: TextButton.styleFrom(foregroundColor: darkPrimary),
                    icon: Icon(Icons.share_outlined, size: screenUtilIconSize),
                    label: const Text(
                      'Share',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ],
            ),
            Container(
              height: 1,
              margin: const EdgeInsets.only(bottom: 10),
              color: borderColor,
            ),
            Row(
              children: [
                const ProfileAvatar(
                  imagePath: 'assets/images/ken_profile.jpg',
                  radius: 15,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Write a comment...',
                      hintStyle: TextStyle(
                        color: hintText,
                        fontSize: ScreenUtil().setSp(12),
                      ),
                      isDense: true,
                      filled: true,
                      fillColor: subtleBackground,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: ScreenUtil().setWidth(14),
                        vertical: ScreenUtil().setHeight(10),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                foregroundColor: darkPrimary,
              ),
              child: const Text(
                'View all comments',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
