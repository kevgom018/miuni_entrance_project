import 'package:equatable/equatable.dart';

abstract class UserEntity extends Equatable {
  final String id;
  final String name;
  final String email;
  final String phone;
  final bool verified;
  final String? photoUrl;

  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.verified,
    this.photoUrl,
  });

  @override
  List<Object?> get props => [name, email, phone, photoUrl];
}
