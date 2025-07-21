import 'package:miuni_entrance_project/domain/entities/user.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.name,
    required super.email,
    required super.phone,
    required super.verified,
    super.photoUrl,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? "NoID",
      name: json['name'] ?? "NoName",
      email: json['email'] ?? "NoEmail",
      phone: json['phone'] ?? "NoPhone",
      verified: json['verified'] ?? false,
      photoUrl: (json['photoUrl'] != null && json['photoUrl'] != "")
          ? json['photoUrl']
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'verified': verified,
      'photoUrl': photoUrl,
    };
  }

  factory UserModel.fromEntity(UserEntity entity) {
    return UserModel(
      id: entity.id,
      name: entity.name,
      email: entity.email,
      phone: entity.phone,
      verified: entity.verified,
      photoUrl: entity.photoUrl,
    );
  }
}
