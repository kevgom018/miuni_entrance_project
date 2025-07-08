import 'package:miuni_entrance_project/domain/entities/service_entity.dart';
import 'dart:math';

class ServiceModel extends ServiceEntity {
  ServiceModel({
    required super.name,
    required super.location,
    required super.workerName,
    required super.datePosted,
    required super.stars,
    required super.description,
    super.pictureUrl,
    super.imagesUrls,
  }) {
    stars = min(stars, 5); // Handle invalid stars amount
  }
}
