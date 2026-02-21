class ProfileModel {
  final String name;
  final String email;
  final int score;
  final int rank;
  final String createdAt;
  final String profileImage;

  ProfileModel({
    required this.name,
    required this.email,
    required this.score,
    required this.rank,
    required this.createdAt,
    required this.profileImage,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      name: json["name"]?.toString() ?? "",
      email: json["email"]?.toString() ?? "",
      score: int.tryParse((json["score"] ?? 0).toString()) ?? 0, // ✅
      rank: int.tryParse((json["rank"] ?? 0).toString()) ?? 0,   // ✅
      createdAt: json["created_at"]?.toString() ?? "",
      profileImage: json["profile_image"]?.toString() ?? "",
    );
  }
}
