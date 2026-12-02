import 'package:feria_mobprog/constants.dart';
import 'package:feria_mobprog/widgets/custom_text.dart';
import 'package:material_ui/material_ui.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 32),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: cardBackground,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: borderColor),
        ),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 44,
              backgroundImage: AssetImage('assets/images/ken_profile.jpg'),
            ),
            const SizedBox(height: 14),
            const CustomText(
              text: 'Ken Feria',
              fontSize: 22,
              color: darkPrimary,
              fontWeight: FontWeight.w700,
              fontFamily: 'Klavika',
            ),
            const SizedBox(height: 6),
            const CustomText(
              text: 'Student • Content creator',
              fontSize: 14,
              color: secondary,
            ),
            const SizedBox(height: 22),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                _ProfileStat(value: '128', label: 'Posts'),
                _ProfileStat(value: '1.2K', label: 'Friends'),
                _ProfileStat(value: '340', label: 'Following'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  const _ProfileStat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomText(
          text: value,
          fontSize: 17,
          color: darkPrimary,
          fontWeight: FontWeight.w700,
        ),
        const SizedBox(height: 4),
        CustomText(text: label, fontSize: 12, color: secondaryText),
      ],
    );
  }
}
