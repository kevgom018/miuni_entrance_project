import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/data/data_sources/local/app_database.dart';
import 'package:miuni_entrance_project/data/data_sources/remote/services_firebase_service.dart';
import 'package:miuni_entrance_project/data/models/service.dart';
import 'package:miuni_entrance_project/domain/entities/service.dart';
import 'package:miuni_entrance_project/domain/repositories/service_repository.dart';

class ServiceRepositoryImpl implements ServiceRepository {
  final ServicesFirebaseService servicesFirebaseService;
  late final AppDatabase? appDatabase;

  ServiceRepositoryImpl(this.servicesFirebaseService); //, this.appDatabase);

  @override
  Future<DataState<List<ServiceModel>>> getAllServices() {
    return servicesFirebaseService.getAllServices();
  }

  @override
  Future<void> saveService(ServiceEntity service) {
    return appDatabase!.saveService(ServiceModel.fromEntity(service));
  }

  @override
  Future<void> deleteService(ServiceEntity service) {
    return appDatabase!.deleteService(ServiceModel.fromEntity(service));
  }

  @override
  Future<void> deleteAllServices() {
    return appDatabase!.deleteAllServices();
  }

  @override
  Future<List<ServiceModel>> getSavedServices() {
    return appDatabase!.getSavedServices();
  }
}
