class GroupModel {
  GroupModel({
    this.id,
    required this.name,
    required this.simplifyByDefault,
    required this.imageUrl,
  });

  final int? id;
  final String? name;
  final bool? simplifyByDefault;
  final String? imageUrl;

  factory GroupModel.fromJson(Map<String, dynamic> json) {
    return GroupModel(
      id: json["id"],
      name: json["name"],
      simplifyByDefault: json["simplifyByDefault"],
      imageUrl: json["imageUrl"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "simplifyByDefault": simplifyByDefault,
        "imageUrl": imageUrl,
      };
}