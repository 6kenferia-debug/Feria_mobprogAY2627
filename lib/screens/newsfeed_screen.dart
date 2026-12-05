import 'package:feria_mobprog/widgets/newsfeed_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:feria_mobprog/constants.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        Container(
          margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: cardBackground,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: borderColor),
          ),
          child: Row(
            children: [
              const CircleAvatar(
                radius: 20,
                backgroundImage: AssetImage('assets/images/ken_profile.jpg'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: subtleBackground,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    "What's on your mind?",
                    style: TextStyle(color: secondaryText, fontSize: 14),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                tooltip: 'Add photo',
                onPressed: () {},
                color: primary,
                icon: const Icon(Icons.photo_library_outlined),
              ),
            ],
          ),
        ),
        NewsfeedCard(
          userName: 'Ken Feria',
          postContent: 'Kinda miss them not a little much #1WeekNa',
          date: '3 hours ago',
          numOfLikes: 1,
          profileImagePath: 'assets/images/ken_profile.jpg',
        ), // NewsfeedCard
        NewsfeedCard(
          userName: 'Xyle Tan',
          postContent: '',
          date: 'November 16, 2026',
          numOfLikes: 256,
          hasImages: true,
          imageAssetPath: 'assets/images/food_date.jpg',
          profileImagePath: 'assets/images/xyle_profile.jpg',
        ), // NewsfeedCard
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
          postContent: 'Movie night date with him <3',
          date: 'November 22, 2026',
          numOfLikes: 143,
          hasImages: true,
          imageAssetPath: 'assets/images/movie_night.jpg',
          profileImagePath: 'assets/images/ken_profile.jpg',
        ),
        NewsfeedCard(
          userName: 'Joy Cean',
          postContent: 'Naka pull ako ng BT21 Koya Blindbox!',
          date: 'November 11, 2026',
          numOfLikes: 34,
          hasImages: true,
          imageNetworkPath: 'https://picsum.photos/seed/blindbox/640/400',
          profileImagePath: 'https://i.pravatar.cc/100?img=47',
        ),
        NewsfeedCard(
          userName: 'Angel Delos Santos',
          postContent: 'Ang mahal ng mga bilihin ngayon, grabe! #Inflation2026',
          date: 'November 7, 2026',
          numOfLikes: 10,
        ),
        NewsfeedCard(
          userName: 'Ken Feria',
          postContent: 'Capstone Title Defended! #GraduateNaBaAko?',
          date: 'October 12, 2026',
          numOfLikes: 7,
          profileImagePath: 'assets/images/ken_profile.jpg',
        ),
        NewsfeedCard(
          userName: 'Ken Feria',
          postContent:
              'I hope we could still play again in another life? #RestInPeace',
          date: 'September 2, 2026',
          profileImagePath: 'assets/images/ken_profile.jpg',
        ),
        NewsfeedCard(
          userName: 'Ken Feria',
          postContent: 'You ghosted them, yet they picked you up right where you left off. #ThankfulFriend #CollegeAndBeyond',
          date: 'July 13, 2026',
          numOfLikes: 16,
          profileImagePath: 'assets/images/ken_profile.jpg',
        ),
        NewsfeedCard(
          userName: 'Ken Feria',
          postContent: 'Proud to be a CSE-Pro Passer #FirstTake',
          date: 'May 6, 2026',
          numOfLikes: 21,
          profileImagePath: 'assets/images/ken_profile.jpg',
        ), // NewsfeedCard
      ],
    ); //ListView
  }
}
