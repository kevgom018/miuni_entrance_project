import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/domain/entities/service.dart';

abstract class ServiceRepository {
  Future<DataState<ServiceEntity>> fetchService(ServiceEntity service);

  Future<DataState<List<ServiceEntity>>> fetchServicesByCategory(
    String field,
    dynamic value,
  );

  Future<DataState<List<ServiceEntity>>> fetchServices();

  Future<DataState<ServiceEntity>> createService(ServiceEntity service);

  Future<DataState<ServiceEntity>> updateService(ServiceEntity service);

  Future<DataState<void>> deleteService(ServiceEntity service);

  Future<DataState<List<ServiceEntity>>> getSavedServices();

  Future<DataState<void>> saveService(ServiceEntity service);

  Future<DataState<void>> removeService(ServiceEntity service);

  Future<DataState<void>> removeAllServices();
}
