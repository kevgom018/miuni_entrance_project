import 'dart:math';

class ServiceModel {
  late final String name;
  late final String location;
  late final String workerName;
  late final String datePosted;
  late int stars;
  late final String description;
  late final String? pictureUrl;
  late final List<String>? imagesUrls;

  ServiceModel({
    required this.name,
    required this.location,
    required this.workerName,
    required this.datePosted,
    required this.stars,
    required this.description,
    this.pictureUrl,
    this.imagesUrls,
  }) {
    stars = min(stars, 5); // Handle invalid stars amount
  }
}
