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
    required super.stars,
    required super.numVotes,
    required super.price,
    required super.description,
    super.photoUrl,
    super.imagesUrls,
  });

  String formatedDate() {
    return DateFormat('MMMM d, yyyy').format(datePosted);
  }

  @override
  void rate(int stars) {
    final double total = (this.stars * numVotes) + stars;
    numVotes++;
    this.stars = max(min(total / numVotes, 5), 0);
  }

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    if (json['datePosted'] != null && json['datePosted'] is! DateTime) {
      json['datePosted'] = json['datePosted'].toDate();
    }

    return ServiceModel(
      id: json['id'] ?? "NoID",
      name: json['name'] ?? "NoName",
      location: json['location'] ?? "NoLocation",
      userId: json['userId'] ?? "NoUserID",
      workerName: json['workerName'] ?? "NoWorker",
      contactNumber: json['phone'] ?? "NoContact",
      datePosted: json['datePosted'] ?? "UnknownDate",
      stars: double.tryParse(json['stars'].toString()) ?? 0.0,
      numVotes: json['numVotes'] ?? 0,
      price: json['price'] ?? "Custom Prices",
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
      'numVotes': numVotes,
      'price': price,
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
      numVotes: entity.numVotes,
      price: entity.price,
      description: entity.description,
      photoUrl: entity.photoUrl,
      imagesUrls: entity.imagesUrls,
    );
  }
}
