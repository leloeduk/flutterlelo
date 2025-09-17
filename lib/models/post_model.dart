class PostModel {
  final String username;
  final String userImage;
  final String timeAgo;
  final String postImage;

  PostModel({
    required this.username,
    required this.userImage,
    required this.timeAgo,
    required this.postImage,
  });
}

final List<PostModel> posts = [
  PostModel(
    username: "Maurice",
    userImage: "https://randomuser.me/api/portraits/men/75.jpg",
    timeAgo: "5 min ago",
    postImage: "https://images.unsplash.com/photo-1507525428034-b723cf961d3e",
  ),
  PostModel(
    username: "Amira",
    userImage: "https://randomuser.me/api/portraits/women/44.jpg",
    timeAgo: "12 min ago",
    postImage: "https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e",
  ),
  PostModel(
    username: "Daniel",
    userImage: "https://randomuser.me/api/portraits/men/32.jpg",
    timeAgo: "30 min ago",
    postImage: "https://images.unsplash.com/photo-1519681393784-d120267933ba",
  ),
  PostModel(
    username: "Sophie",
    userImage: "https://randomuser.me/api/portraits/women/68.jpg",
    timeAgo: "1h ago",
    postImage: "https://images.unsplash.com/photo-1500530855697-b586d89ba3ee",
  ),
  PostModel(
    username: "Lauren",
    userImage: "https://randomuser.me/api/portraits/women/12.jpg",
    timeAgo: "2h ago",
    postImage: "https://images.unsplash.com/photo-1517816428104-797678c7cf0d",
  ),
];
