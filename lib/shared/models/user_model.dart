class UserModel {
  final String id;
  final String name;
  final String email;
  final String avatar;

  final int level;
  final int xp;
  final Map<String, Map<String, double>> places; // {'Home': {'lat': 0.0, 'lng': 0.0}}

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.avatar,
    required this.level,
    required this.xp,
    this.places = const {},
  });

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? avatar,
    int? level,
    int? xp,
    Map<String, Map<String, double>>? places,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      avatar: avatar ?? this.avatar,
      level: level ?? this.level,
      xp: xp ?? this.xp,
      places: places ?? this.places,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "name": name,
      "email": email,
      "avatar": avatar,
      "level": level,
      "xp": xp,
      "places": places,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map["id"] ?? "",
      name: map["name"] ?? "",
      email: map["email"] ?? "",
      avatar: map["avatar"] ?? "",
      level: map["level"] ?? 1,
      xp: map["xp"] ?? 0,
      places: Map<String, Map<String, double>>.from(
        (map["places"] as Map? ?? {}).map(
          (k, v) => MapEntry(k as String, Map<String, double>.from(v as Map)),
        ),
      ),
    );
  }
}