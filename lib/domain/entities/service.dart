import 'package:equatable/equatable.dart';

abstract class ServiceEntity extends Equatable {
  final String id;
  final String name;
  final String location;
  final String userId;
  final String workerName;
  final String contactNumber;
  final DateTime datePosted;
  double stars;
  int numVotes;
  final String price;
  final String description;
  final String? photoUrl;
  final List<dynamic>? imagesUrls;

  ServiceEntity({
    required this.id,
    required this.name,
    required this.location,
    required this.userId,
    required this.workerName,
    required this.contactNumber,
    required this.datePosted,
    required this.stars,
    required this.numVotes,
    required this.price,
    required this.description,
    this.photoUrl,
    this.imagesUrls,
  });

  void rate(int stars);

  @override
  List<Object?> get props => [name, location, userId, description];
}
