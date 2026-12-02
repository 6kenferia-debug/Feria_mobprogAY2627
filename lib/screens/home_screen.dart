import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:feria_mobprog/constants.dart';
import 'package:feria_mobprog/screens/newsfeed_screen.dart';
import 'package:feria_mobprog/screens/notification_screen.dart';
import 'package:feria_mobprog/screens/profile_screen.dart';
import 'package:feria_mobprog/widgets/custom_text.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const _pageTitles = ['KenTalks', 'Notifications', 'Profile'];

  int _selectedIndex = 0;
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 68,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: borderColor),
        ),
        title: CustomText(
          text: _pageTitles[_selectedIndex],
          fontSize: ScreenUtil().setSp(22),
          color: darkPrimary,
          fontFamily: 'Klavika',
          fontWeight: FontWeight.w700,
        ),
        actions: [
          if (_selectedIndex != 2)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: IconButton(
                tooltip: 'Search',
                onPressed: () {},
                style: IconButton.styleFrom(
                  backgroundColor: subtleBackground,
                  foregroundColor: primary,
                ),
                icon: const Icon(Icons.search_rounded),
              ),
            ),
        ],
      ),
      body: PageView(
        controller: _pageController,
        children: <Widget>[
          const NewsfeedScreen(),
          const NotificationScreen(),
          const ProfileScreen(),
        ],
        onPageChanged: (page) {
          setState(() {
            _selectedIndex = page;
          });
        },
      ), // PageView
      bottomNavigationBar: BottomNavigationBar(
        showUnselectedLabels: true,
        showSelectedLabels: true,
        onTap: _onTappedBar,
        type: BottomNavigationBarType.fixed,
        elevation: 12,
        backgroundColor: cardBackground,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_none_rounded),
            activeIcon: Icon(Icons.notifications_rounded),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            activeIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
        selectedItemColor: primary,
        unselectedItemColor: secondary,
        currentIndex: _selectedIndex,
      ),
    );
  }

  void _onTappedBar(int value) {
    _pageController.animateToPage(
      value,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }
}
