

class RankingUserModel {
  final int rank;
  final String id;
  final String name;
  final String email;
  final int score;
  final String image;

  RankingUserModel({
    required this.rank,
    required this.id,
    required this.name,
    required this.email,
    required this.score,
    required this.image,
  });

  factory RankingUserModel.fromJson(Map<String, dynamic> json) {
    return RankingUserModel(
      rank: int.tryParse((json["rank"] ?? 0).toString()) ?? 0,
      id: (json["id"] ?? "").toString(),
      name: (json["name"] ?? "").toString(),
      email: (json["email"] ?? "").toString(),
      score: int.tryParse((json["score"] ?? 0).toString()) ?? 0,
      image: (json["profile_image"] ?? "").toString(),
    );
  }
}