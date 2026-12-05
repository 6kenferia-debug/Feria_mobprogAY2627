import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:feria_mobprog/constants.dart';
import 'package:feria_mobprog/widgets/custom_text.dart';
import 'package:feria_mobprog/widgets/profile_avatar.dart';
import 'package:material_ui/material_ui.dart';

class NotificationWidget extends StatelessWidget {
  const NotificationWidget({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.timeAgo = '',
    this.profileImagePath,
  });

  final String name;
  final String post;
  final String description;
  final String timeAgo;
  final String? profileImagePath;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(14)),
      decoration: BoxDecoration(
        color: cardBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProfileAvatar(
            imagePath: profileImagePath,
            radius: ScreenUtil().setSp(22),
          ),
          SizedBox(width: ScreenUtil().setWidth(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    style: const TextStyle(
                      fontFamily: 'Frutiger',
                      color: strongText,
                      fontSize: 14,
                      height: 1.35,
                    ),
                    children: [
                      TextSpan(
                        text: '$name ',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      TextSpan(text: description),
                    ],
                  ),
                ),
                SizedBox(height: ScreenUtil().setHeight(4)),
                CustomText(
                  text: post,
                  fontSize: ScreenUtil().setSp(12),
                  color: primary,
                ),
                if (timeAgo.isNotEmpty) ...[
                  SizedBox(height: ScreenUtil().setHeight(5)),
                  CustomText(
                    text: timeAgo,
                    fontSize: ScreenUtil().setSp(11),
                    color: secondaryText,
                  ),
                ],
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded, color: secondaryText),
        ],
      ),
    );
  }
}
