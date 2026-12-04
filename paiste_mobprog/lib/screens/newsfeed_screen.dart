import 'package:flutter/material.dart';
import 'package:paiste_mobprog/widgets/newsfeed_card.dart';
 
class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});
 
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsfeedCard(
          userName: 'PaisteVA',
          postContent: 'Bakit lalagyan ng tax ang kape?',
          date: '6 hours ago',
          numOfLikes: 108,
        ),
        NewsfeedCard(
          userName: 'bartulumeJR',
          postContent:
              ' walang hiya si marco',
          date: 'June 12, 2025',
          numOfLikes: 809,
          hasImage: true,
        ),
      ],
    );
  }
}
 
 