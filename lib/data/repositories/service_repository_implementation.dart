import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/data/data_sources/local/app_database.dart';
import 'package:miuni_entrance_project/data/data_sources/remote/services_service.dart';
import 'package:miuni_entrance_project/data/models/service.dart';
import 'package:miuni_entrance_project/domain/entities/service.dart';
import 'package:miuni_entrance_project/domain/repositories/service_repository.dart';

class ServiceRepositoryImpl implements ServiceRepository {
  final ServicesFirebaseService servicesFirebaseService;
  late final AppDatabase appDatabase;

  ServiceRepositoryImpl(this.servicesFirebaseService, this.appDatabase);

  @override
  Future<DataState<ServiceModel>> fetchService(ServiceEntity service) {
    return servicesFirebaseService.fetchService(service.id);
  }

  @override
  Future<DataState<List<ServiceModel>>> fetchServicesByCategory(
    String field,
    dynamic value,
  ) {
    return servicesFirebaseService.fetchServicesByCategory(field, value);
  }

  @override
  Future<DataState<List<ServiceModel>>> fetchServices() {
    return servicesFirebaseService.fetchServices();
  }

  @override
  Future<DataState<ServiceModel>> createService(ServiceEntity service) {
    return servicesFirebaseService.createService(
      ServiceModel.fromEntity(service),
    );
  }

  @override
  Future<DataState<ServiceModel>> updateService(ServiceEntity service) {
    return servicesFirebaseService.updateService(
      ServiceModel.fromEntity(service),
    );
  }

  @override
  Future<DataState<void>> deleteService(ServiceEntity service) {
    return servicesFirebaseService.deleteService(service.id);
  }

  @override
  Future<DataState<void>> saveService(ServiceEntity service) {
    return appDatabase.saveService(ServiceModel.fromEntity(service));
  }

  @override
  Future<DataState<void>> removeService(ServiceEntity service) {
    return appDatabase.removeService(ServiceModel.fromEntity(service));
  }

  @override
  Future<DataState<void>> removeAllServices() {
    return appDatabase.removeAllServices();
  }

  @override
  Future<DataState<List<ServiceModel>>> getSavedServices() {
    return appDatabase.getSavedServices();
  }
}
