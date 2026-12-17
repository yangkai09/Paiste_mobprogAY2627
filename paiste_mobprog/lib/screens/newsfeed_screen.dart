import 'package:flutter/material.dart';
import 'package:paiste_mobprog/widgets/post_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsfeedCard(
          userName: 'Maya_Reyes',
          postContent: 'Learning Flutter one widget at a time.',
          date: 'Dec 15, 2026',
          numOfLikes: 125,
          avatarPath: 'assets/images/download (1).jpg',
        ),
        NewsfeedCard(
          userName: 'John_DelaCruz',
          postContent: 'Small progress every day adds up.',
          date: 'Dec 14, 2026',
          numOfLikes: 98,
          hasImage: true,
          avatarPath: 'assets/images/download.jpg',
        ),
        NewsfeedCard(
          userName: 'Ana_Santos',
          postContent: 'Built my first responsive layout today!',
          date: 'Dec 13, 2026',
          numOfLikes: 210,
          avatarPath: 'assets/images/images (1).jpg',
        ),
        NewsfeedCard(
          userName: 'Carl_Mendoza',
          postContent: 'Coffee, code, and a fresh idea.',
          date: 'Dec 12, 2026',
          numOfLikes: 76,
          avatarPath: 'assets/images/images.jpg',
        ),
        NewsfeedCard(
          userName: 'Nina_Lopez',
          postContent: 'Debugging is part of the journey.',
          date: 'Dec 11, 2026',
          numOfLikes: 143,
          avatarPath: 'assets/images/owl.jpg',
        ),
        NewsfeedCard(
          userName: 'Mark_Rivera',
          postContent: 'Sharing what I learned with my team.',
          date: 'Dec 10, 2026',
          numOfLikes: 89,
          avatarPath: 'assets/images/NUCCITLogo_Black.png',
        ),
        NewsfeedCard(
          userName: 'Joy_Garcia',
          postContent: 'A good app starts with a clear design.',
          date: 'Dec 9, 2026',
          numOfLikes: 167,
          avatarPath: 'assets/images/NUCCITLogo_White.png',
        ),
        NewsfeedCard(
          userName: 'Paolo_Ramos',
          postContent: 'Testing today for a smoother tomorrow.',
          date: 'Dec 8, 2026',
          numOfLikes: 102,
          avatarPath:
              'assets/images/354154468_168642492735864_785912696018476697_n.jpg.jpeg',
        ),
        NewsfeedCard(
          userName: 'Lia_Fernandez',
          postContent: 'Every error is a chance to learn.',
          date: 'Dec 7, 2026',
          numOfLikes: 134,
          avatarPath: 'assets/images/IMG_20260207_164815.jpg',
        ),
        NewsfeedCard(
          userName: 'EJ_Torres',
          postContent: 'Finished my first Flutter screen!',
          date: 'Dec 6, 2026',
          numOfLikes: 188,
          avatarLabel: 'ET',
        ),
      ],
    );
  }
}
