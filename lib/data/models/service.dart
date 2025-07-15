import 'package:intl/intl.dart';
import 'package:miuni_entrance_project/domain/entities/service.dart';
import 'dart:math';

class ServiceModel extends ServiceEntity {
  ServiceModel({
    required super.id,
    required super.name,
    required super.location,
    required super.userId,
    required super.workerName,
    required super.contactNumber,
    required super.datePosted,
    required stars,
    required super.description,
    super.photoUrl,
    super.imagesUrls,
  }) : super(stars: max(min(stars, 5), 0));

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      id: json['id'] ?? "NoID",
      name: json['name'] ?? "NoName",
      location: json['location'] ?? "NoLocation",
      userId: json['userId'] ?? "NoUserID",
      workerName: json['workerName'] ?? "NoWorker",
      contactNumber: json['phone'] ?? "NoContact",
      datePosted: json['datePosted'] != null
          ? DateFormat('MMMM d, y').format((json['datePosted']).toDate())
          : "UnknownDate",
      stars: json['stars'] ?? 0,
      description: json['description'] ?? "NoDescription",
      photoUrl: (json['photoUrl'] != null && json['photoUrl'] != "")
          ? json['photoUrl']
          : null,
      imagesUrls: json['imagesUrls'] ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'location': location,
      'userId': userId,
      'datePosted': datePosted,
      'stars': stars,
      'description': description,
      'imagesUrls': imagesUrls,
    };
  }

  factory ServiceModel.fromEntity(ServiceEntity entity) {
    return ServiceModel(
      id: entity.id,
      name: entity.name,
      location: entity.location,
      userId: entity.userId,
      workerName: entity.workerName,
      contactNumber: entity.contactNumber,
      datePosted: entity.datePosted,
      stars: entity.stars,
      description: entity.description,
      photoUrl: entity.photoUrl,
      imagesUrls: entity.imagesUrls,
    );
  }
}
