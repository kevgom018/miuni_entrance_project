import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/domain/entities/service.dart';

abstract class ServiceRepository {
  Future<DataState<List<ServiceEntity>>> getAllServices();

  Future<DataState<ServiceEntity>> createService(ServiceEntity service);

  Future<DataState<ServiceEntity>> updateService(ServiceEntity service);

  Future<DataState<void>> deleteService(ServiceEntity service);

  Future<List<ServiceEntity>> getSavedServices();

  Future<void> saveService(ServiceEntity service);

  Future<void> removeService(ServiceEntity service);

  Future<void> removeAllServices();
}
