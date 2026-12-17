import 'package:flutter/material.dart';

import '../widgets/custom_info.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,

      child: ListView(
        padding: const EdgeInsets.symmetric(vertical: 10),

        children: const [
          CustomInformation(
            name: 'Martinez Alarar',

            post: 'Commented on your post.',

            description: '4 minutes ago',

            imageUrl: 'assets/images/download (1).jpg',
          ),

          CustomInformation(
            name: 'Maya Reyes',

            post: 'Liked your latest photo.',

            description: '8 minutes ago',

            imageUrl: 'assets/images/download.jpg',
          ),

          CustomInformation(
            name: 'John Dela Cruz',

            post: 'Sent you a friend request.',

            description: '12 minutes ago',

            imageUrl: 'assets/images/images (1).jpg',
          ),

          CustomInformation(
            name: 'Ana Santos',

            post: 'Shared your post.',

            description: '18 minutes ago',

            imageUrl: 'assets/images/images.jpg',
          ),

          CustomInformation(
            name: 'Carl Mendoza',

            post: 'Reacted to your profile picture.',

            description: '25 minutes ago',

            imageUrl: 'assets/images/owl.jpg',
          ),

          CustomInformation(
            name: 'Nina Lopez',

            post: 'Mentioned you in a comment.',

            description: '40 minutes ago',

            imageUrl: 'assets/images/NUCCITLogo_Black.png',
          ),

          CustomInformation(
            name: 'Mark Rivera',

            post: 'Liked your post.',

            description: '1 hour ago',

            imageUrl: 'assets/images/NUCCITLogo_White.png',
          ),

          CustomInformation(
            name: 'Joy Garcia',

            post: 'Started following you.',

            description: '2 hours ago',

            imageUrl:
                'assets/images/354154468_168642492735864_785912696018476697_n.jpg.jpeg',
          ),

          CustomInformation(
            name: 'National University',

            post: 'Published a new campus announcement.',

            description: '3 hours ago',

            icon: Icon(Icons.school, size: 35, color: Colors.blue),
          ),

          CustomInformation(
            name: 'Paolo Ramos',

            post: 'Sent you a message.',

            description: '4 hours ago',

            imageUrl: 'assets/images/IMG_20260207_164815.jpg',
          ),

          CustomInformation(
            name: 'Lia Fernandez',

            post: 'Replied to your comment.',

            description: '5 hours ago',

            profileLabel: 'LF',
          ),

          CustomInformation(
            name: 'EJ Torres',

            post: 'Accepted your friend request.',

            description: '6 hours ago',

            profileLabel: 'ET',
          ),

          CustomInformation(
            name: 'Angela Cruz',

            post: 'Tagged you in a photo.',

            description: '7 hours ago',

            profileLabel: 'AC',
          ),

          CustomInformation(
            name: 'Nicole Garcia',

            post: 'Shared a new update.',

            description: '8 hours ago',

            profileLabel: 'NG',
          ),

          CustomInformation(
            name: 'Robert Mendoza',

            post: 'Liked your comment.',

            description: '9 hours ago',

            profileLabel: 'RM',
          ),

          CustomInformation(
            name: 'Kevin Reyes',

            post: 'Invited you to an event.',

            description: '10 hours ago',

            profileLabel: 'KR',
          ),

          CustomInformation(
            name: 'Mobile Programming',

            post: 'A new Flutter activity is available.',

            description: 'Yesterday',

            icon: Icon(Icons.code, size: 35, color: Colors.blue),
          ),

          CustomInformation(
            name: 'David Flores',

            post: 'Reacted to your post.',

            description: 'Yesterday',

            profileLabel: 'DF',
          ),

          CustomInformation(
            name: 'Christian Ramos',

            post: 'Started following you.',

            description: 'Yesterday',

            profileLabel: 'CR',
          ),

          CustomInformation(
            name: 'Tambayan',

            post: 'Welcome to the community!',

            description: 'Yesterday',

            profileLabel: 'T',
          ),
        ],
      ),
    );
  }
}
