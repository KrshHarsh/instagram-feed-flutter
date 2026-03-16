// lib/models/post_model.dart

class PostModel {
  final String id;
  final UserModel user;
  final List<String> imageUrls;
  final String caption;
  final List<String> likedByPreviews;
  int likeCount;
  final int commentCount;
  final String timeAgo;
  bool isLiked;
  bool isSaved;

  PostModel({
    required this.id,
    required this.user,
    required this.imageUrls,
    required this.caption,
    required this.likedByPreviews,
    required this.likeCount,
    required this.commentCount,
    required this.timeAgo,
    this.isLiked = false,
    this.isSaved = false,
  });

  PostModel copyWith({bool? isLiked, bool? isSaved, int? likeCount}) {
    return PostModel(
      id: id,
      user: user,
      imageUrls: imageUrls,
      caption: caption,
      likedByPreviews: likedByPreviews,
      likeCount: likeCount ?? this.likeCount,
      commentCount: commentCount,
      timeAgo: timeAgo,
      isLiked: isLiked ?? this.isLiked,
      isSaved: isSaved ?? this.isSaved,
    );
  }
}

class UserModel {
  final String id;
  final String username;
  final String avatarUrl;
  final bool hasStory;
  final bool hasSeenStory;
  final bool isVerified;

  const UserModel({
    required this.id,
    required this.username,
    required this.avatarUrl,
    this.hasStory = false,
    this.hasSeenStory = false,
    this.isVerified = false,
  });
}

class StoryModel {
  final String id;
  final UserModel user;
  bool isSeen;

  StoryModel({required this.id, required this.user, this.isSeen = false});
}
