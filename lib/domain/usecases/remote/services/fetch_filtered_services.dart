import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/core/usecase/usecase.dart';
import 'package:miuni_entrance_project/domain/entities/service.dart';
import 'package:miuni_entrance_project/domain/repositories/service_repository.dart';

class FetchFilteredServicesUseCase
    implements UseCase<DataState<List<ServiceEntity>>, FilterParams> {
  final ServiceRepository _serviceRepository;

  FetchFilteredServicesUseCase(this._serviceRepository);

  @override
  Future<DataState<List<ServiceEntity>>> call({FilterParams? params}) {
    return _serviceRepository.fetchServicesByCategory(
      params!.field,
      params.value,
    );
  }
}

class FilterParams {
  final String field;
  final String value;
  const FilterParams({required this.field, required this.value});
}
