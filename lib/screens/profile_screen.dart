import 'package:feria_mobprog/constants.dart';
import 'package:feria_mobprog/widgets/custom_button.dart';
import 'package:feria_mobprog/widgets/custom_text.dart';
import 'package:feria_mobprog/widgets/newsfeed_card.dart';
import 'package:feria_mobprog/widgets/profile_avatar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const _photos = [
    'assets/images/food_date.jpg',
    'assets/images/movie_night.jpg',
    'assets/images/iron_man.jpg',
    'assets/images/ken_profile.jpg',
  ];

  bool _isFollowing = false;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverToBoxAdapter(child: _profileHeader()),
          SliverPersistentHeader(
            pinned: true,
            delegate: _ProfileTabBarDelegate(
              TabBar(
                indicatorColor: primary,
                labelColor: primary,
                unselectedLabelColor: secondaryText,
                tabs: const [
                  Tab(text: 'Posts'),
                  Tab(text: 'About'),
                  Tab(text: 'Photos'),
                ],
              ),
            ),
          ),
        ],
        body: TabBarView(children: [_posts(), _about(), _photosGrid()]),
      ),
    );
  }

  Widget _profileHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            SizedBox(
              height: 175,
              width: double.infinity,
              child: Image.asset(
                'assets/images/movie_night.jpg',
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Container(
                  color: subtleBackground,
                  alignment: Alignment.center,
                  child: const Icon(Icons.image_not_supported_outlined),
                ),
              ),
            ),
            Positioned(
              bottom: -42,
              left: 20,
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  const ProfileAvatar(
                    imagePath: 'assets/images/ken_profile.jpg',
                    radius: 48,
                  ),
                  CircleAvatar(
                    radius: 15,
                    backgroundColor: cardBackground,
                    child: Icon(Icons.camera_alt, size: 16, color: darkPrimary),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 52),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: 'Ken Feria',
                fontSize: ScreenUtil().setSp(21),
                color: primaryText,
                fontWeight: FontWeight.bold,
              ),
              const SizedBox(height: 3),
              const CustomText(
                text: 'Student • Content creator',
                fontSize: 13,
                color: secondaryText,
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  const _ProfileStat(value: '1.2K', label: 'Followers'),
                  const SizedBox(width: 18),
                  const _ProfileStat(value: '340', label: 'Following'),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  if (_isFollowing)
                    OutlinedButton.icon(
                      onPressed: () => setState(() => _isFollowing = false),
                      icon: const Icon(Icons.check_rounded, size: 18),
                      label: const Text('Following'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: primary,
                        side: const BorderSide(color: primary),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 12,
                        ),
                        shape: const StadiumBorder(),
                      ),
                    )
                  else
                    ElevatedButton.icon(
                      onPressed: () => setState(() => _isFollowing = true),
                      icon: const Icon(
                        Icons.person_add_alt_1_rounded,
                        size: 18,
                      ),
                      label: const Text('Follow'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primary,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 12,
                        ),
                        shape: const StadiumBorder(),
                      ),
                    ),
                  const SizedBox(width: 8),
                  CustomButton(
                    buttonName: 'Message',
                    onPressed: () {},
                    buttonType: 'outlined',
                    outlineColor: primary,
                    fontColor: primary,
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  Widget _posts() {
    return ListView(
      padding: const EdgeInsets.only(top: 8, bottom: 20),
      children: const [
        NewsfeedCard(
          userName: 'Ken Feria',
          postContent: 'Kinda miss them not a little much #1WeekNa',
          date: '3 hours ago',
          numOfLikes: 1,
          profileImagePath: 'assets/images/ken_profile.jpg',
        ),
        NewsfeedCard(
          userName: 'Ken Feria',
          postContent: 'Christman is in the air! I can feel it. #Christmas2026',
          date: 'November 21, 2026',
          numOfLikes: 4326,
          hasImages: true,
          imageAssetPath: 'assets/images/movie_night.jpg',
          profileImagePath: 'assets/images/ken_profile.jpg',
        ),
        NewsfeedCard(
          userName: 'Ken Feria',
          postContent: 'Capstone Title Defended! #GraduateNaBaAko?',
          date: 'October 12, 2026',
          numOfLikes: 7,
          profileImagePath: 'assets/images/ken_profile.jpg',
        ),
      ],
    );
  }

  Widget _about() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        _AboutItem(
          icon: Icons.school_outlined,
          title: 'Education',
          details: 'Student',
        ),
        _AboutItem(
          icon: Icons.interests_outlined,
          title: 'Interests',
          details: 'Technology, movies, and spending time with friends',
        ),
        _AboutItem(
          icon: Icons.person_outline_rounded,
          title: 'About me',
          details: 'Sharing life updates, memories, and milestones.',
        ),
      ],
    );
  }

  Widget _photosGrid() {
    return GridView.count(
      padding: const EdgeInsets.all(12),
      crossAxisCount: 2,
      crossAxisSpacing: 8,
      mainAxisSpacing: 8,
      children: [
        for (final photo in _photos)
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              photo,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                color: subtleBackground,
                alignment: Alignment.center,
                child: const Icon(Icons.broken_image_outlined),
              ),
            ),
          ),
      ],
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
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          text: value,
          fontSize: 14,
          color: primaryText,
          fontWeight: FontWeight.bold,
        ),
        CustomText(text: label, fontSize: 11, color: secondaryText),
      ],
    );
  }
}

class _AboutItem extends StatelessWidget {
  const _AboutItem({
    required this.icon,
    required this.title,
    required this.details,
  });

  final IconData icon;
  final String title;
  final String details;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, color: primary),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(details),
      ),
    );
  }
}

class _ProfileTabBarDelegate extends SliverPersistentHeaderDelegate {
  const _ProfileTabBarDelegate(this.tabBar);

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
    return Container(color: cardBackground, child: tabBar);
  }

  @override
  bool shouldRebuild(_ProfileTabBarDelegate oldDelegate) =>
      tabBar != oldDelegate.tabBar;
}
