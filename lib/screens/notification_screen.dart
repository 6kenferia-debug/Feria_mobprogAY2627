import 'package:material_ui/material_ui.dart';
import 'package:feria_mobprog/widgets/notification_widget.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: const [
        NotificationWidget(
          description: 'liked your post',
          post: 'Christman is in the air!',
          name: 'Xyle Tan',
          timeAgo: '12 min',
          profileImagePath: 'assets/images/xyle_profile.jpg',
        ),
        SizedBox(height: 10),
        NotificationWidget(
          description: 'commented on your post',
          post: 'Capstone Title Defended!',
          name: 'Joy Cean',
          timeAgo: '1 hr',
          profileImagePath: 'https://i.pravatar.cc/100?img=47',
        ),
        SizedBox(height: 10),
        NotificationWidget(
          description: 'shared your post',
          post: 'Proud to be a CSE-Pro Passer',
          name: 'Angel Delos Santos',
          timeAgo: 'Yesterday',
          profileImagePath: '',
        ),
      ],
    );
  }
}
