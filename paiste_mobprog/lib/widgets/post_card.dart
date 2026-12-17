import 'package:flutter/material.dart';

class PostCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String? imageUrl;
  final String? profileImageUrl;
  final String? postImagePath;
  final String? avatarPath;
  final String? avatarLabel;
  final bool hasImage;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.imageUrl,
    this.profileImageUrl,
    this.postImagePath,
    this.avatarPath,
    this.avatarLabel,
    this.hasImage = false,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool isLiked = false;

  late int likes;

  final TextEditingController commentController = TextEditingController();

  final FocusNode commentFocus = FocusNode();

  final List<String> comments = [];

  static const Color primaryColor = Color(0xFF1877F2);

  @override
  void initState() {
    super.initState();
    likes = widget.numOfLikes;
  }

  @override
  void dispose() {
    commentController.dispose();
    commentFocus.dispose();
    super.dispose();
  }

  void toggleLike() {
    setState(() {
      isLiked = !isLiked;
      likes += isLiked ? 1 : -1;
    });
  }

  void addComment() {
    final comment = commentController.text.trim();

    if (comment.isEmpty) return;

    setState(() {
      comments.add(comment);
      commentController.clear();
    });
  }

  Widget buildImage(
    String? path, {
    double? width,
    double? height,
    bool isAvatar = false,
  }) {
    final fallback = Container(
      width: width,
      height: height,
      color: Colors.grey.shade200,
      child: isAvatar && widget.avatarLabel != null
          ? Center(
              child: Text(
                widget.avatarLabel!,
                style: const TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
          : Icon(
              isAvatar ? Icons.person : Icons.broken_image,
              color: Colors.grey,
              size: isAvatar ? 25 : 40,
            ),
    );

    if (path == null || path.trim().isEmpty) {
      return fallback;
    }

    if (path.startsWith('http://') || path.startsWith('https://')) {
      return Image.network(
        path,
        width: width,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return fallback;
        },
      );
    }

    return Image.asset(
      path,
      width: width,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return fallback;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final postImage = widget.imageUrl ?? widget.postImagePath;

    final profileImage = widget.profileImageUrl ?? widget.avatarPath;

    return Card(
      color: Colors.white,
      elevation: 1,

      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),

      child: Padding(
        padding: const EdgeInsets.all(12),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // PROFILE INFORMATION

            Row(
              children: [
                ClipOval(
                  child: buildImage(
                    profileImage,
                    width: 45,
                    height: 45,
                    isAvatar: true,
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(
                        widget.userName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),

                      Row(
                        children: [
                          Text(
                            widget.date,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),

                          const SizedBox(width: 5),

                          const Icon(
                            Icons.public,
                            size: 13,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const Icon(Icons.more_horiz),
              ],
            ),

            const SizedBox(height: 12),

            // POST CONTENT
            Text(widget.postContent, style: const TextStyle(fontSize: 14)),

            const SizedBox(height: 10),

            // POST IMAGE
            if (postImage != null && postImage.trim().isNotEmpty)
              buildImage(postImage, width: double.infinity, height: 220),

            const SizedBox(height: 10),

            // LIKE AND COMMENT COUNTER
            Row(
              children: [
                const Icon(Icons.thumb_up, size: 16, color: primaryColor),

                const SizedBox(width: 5),

                Text('$likes'),

                const Spacer(),

                Text('${comments.length} comments'),
              ],
            ),

            const Divider(),

            // LIKE, COMMENT AND SHARE BUTTONS
            Row(
              children: [
                Expanded(
                  child: buildAction(
                    icon: isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                    label: 'Like',
                    color: isLiked ? primaryColor : Colors.grey,
                    onPressed: toggleLike,
                  ),
                ),

                Expanded(
                  child: buildAction(
                    icon: Icons.comment_outlined,
                    label: 'Comment',
                    color: Colors.grey,
                    onPressed: () {
                      commentFocus.requestFocus();
                    },
                  ),
                ),

                Expanded(
                  child: buildAction(
                    icon: Icons.share_outlined,
                    label: 'Share',
                    color: Colors.grey,
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Share selected')),
                      );
                    },
                  ),
                ),
              ],
            ),

            const Divider(),

            // DISPLAY COMMENTS
            for (final comment in comments)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const CircleAvatar(child: Icon(Icons.person)),
                title: Text(comment),
              ),

            // COMMENT INPUT
            Row(
              children: [
                const CircleAvatar(
                  radius: 16,
                  child: Icon(Icons.person, size: 18),
                ),

                const SizedBox(width: 8),

                Expanded(
                  child: TextField(
                    controller: commentController,
                    focusNode: commentFocus,

                    decoration: InputDecoration(
                      hintText: 'Write a comment...',
                      filled: true,
                      fillColor: Colors.grey.shade100,

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),

                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 8,
                      ),
                    ),

                    onSubmitted: (_) => addComment(),
                  ),
                ),

                IconButton(
                  onPressed: addComment,
                  icon: const Icon(Icons.send, color: primaryColor),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildAction({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return InkWell(
      onTap: onPressed,

      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 17, color: color),

            const SizedBox(width: 5),

            Flexible(
              child: Text(
                label,
                style: TextStyle(color: color, fontSize: 12),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Compatibility with Lab Activity 2

class NewsfeedCard extends PostCard {
  const NewsfeedCard({
    super.key,
    required super.userName,
    required super.postContent,
    required super.date,
    super.numOfLikes,
    super.imageUrl,
    super.profileImageUrl,
    super.postImagePath,
    super.avatarPath,
    super.avatarLabel,
    super.hasImage,
  });
}

class NewsFeedCard extends PostCard {
  const NewsFeedCard({
    super.key,
    required super.userName,
    required super.postContent,
    required super.date,
    super.numOfLikes,
    super.imageUrl,
    super.profileImageUrl,
    super.postImagePath,
    super.avatarPath,
    super.avatarLabel,
    super.hasImage,
  });
}
