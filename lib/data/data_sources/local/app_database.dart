import 'package:hive/hive.dart';
import 'package:miuni_entrance_project/data/models/service.dart';

class AppDatabase {
  final Box<ServiceModel> servicesBox =
      Hive.openBox('services') as Box<ServiceModel>;

  Future<void> removeAllServices() async {
    servicesBox.clear();
  }

  Future<void> removeService(ServiceModel service) {
    return servicesBox.delete(service.id);
  }

  Future<List<ServiceModel>> getSavedServices() async {
    return servicesBox.values.toList();
  }

  Future<void> saveService(ServiceModel service) async {
    servicesBox.add(service);
  }
}
