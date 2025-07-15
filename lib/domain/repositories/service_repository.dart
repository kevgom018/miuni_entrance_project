import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/domain/entities/service.dart';

abstract class ServiceRepository {
  Future<DataState<List<ServiceEntity>>> getAllServices();

  Future<List<ServiceEntity>> getSavedServices();

  Future<void> saveService(ServiceEntity service);

  Future<void> deleteService(ServiceEntity service);

  Future<void> deleteAllServices();
}
