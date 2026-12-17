import 'package:flutter/material.dart';

class CustomInformation extends StatelessWidget {
  final String name;

  final String post;

  final String description;

  final String date;

  final String? imageUrl;

  final String? profileImageUrl;

  final String? profileLabel;

  final Widget? icon;

  const CustomInformation({
    super.key,

    required this.name,

    required this.post,

    required this.description,

    this.date = '',

    this.imageUrl,

    this.profileImageUrl,

    this.profileLabel,

    this.icon,
  });

  Widget buildLeading() {
    final path = profileImageUrl ?? imageUrl;

    final fallback = CircleAvatar(
      radius: 25,
      backgroundColor: const Color(0xFFE4E6EB),
      child: profileLabel == null
          ? const Icon(Icons.person, color: Colors.grey, size: 28)
          : Text(
              profileLabel!,
              style: const TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.bold,
              ),
            ),
    );

    if (path == null || path.trim().isEmpty) {
      return icon ?? fallback;
    }

    if (path.startsWith('http://') || path.startsWith('https://')) {
      return ClipOval(
        child: Image.network(
          path,

          width: 50,

          height: 50,

          fit: BoxFit.cover,

          errorBuilder: (context, error, stackTrace) {
            return fallback;
          },
        ),
      );
    }

    return ClipOval(
      child: Image.asset(
        path,

        width: 50,

        height: 50,

        fit: BoxFit.cover,

        errorBuilder: (context, error, stackTrace) {
          return fallback;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          buildLeading(),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  name,

                  style: const TextStyle(
                    fontSize: 16,

                    fontWeight: FontWeight.bold,

                    color: Colors.black,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  post,

                  style: const TextStyle(fontSize: 14, color: Colors.black),
                ),

                const SizedBox(height: 3),

                Text(
                  description,

                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),

                if (date.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),

                    child: Text(
                      date,

                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
