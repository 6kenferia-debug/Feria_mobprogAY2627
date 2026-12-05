import 'package:feria_mobprog/constants.dart';
import 'package:material_ui/material_ui.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key, this.imagePath, this.radius = 21});

  final String? imagePath;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final path = imagePath?.trim() ?? '';
    final fallback = Icon(Icons.person_rounded, color: primary, size: radius);

    return CircleAvatar(
      radius: radius,
      backgroundColor: avatarBackground,
      child: path.isEmpty
          ? fallback
          : ClipOval(
              child: SizedBox.square(
                dimension: radius * 2,
                child: path.startsWith('http://') || path.startsWith('https://')
                    ? Image.network(
                        path,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => fallback,
                      )
                    : Image.asset(
                        path,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => fallback,
                      ),
              ),
            ),
    );
  }
}
