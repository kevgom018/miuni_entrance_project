import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/core/usecase/usecase.dart';
import 'package:miuni_entrance_project/domain/entities/service.dart';
import 'package:miuni_entrance_project/domain/repositories/service_repository.dart';

class RateServiceUseCase
    implements UseCase<DataState<ServiceEntity>, RateServiceParams> {
  final ServiceRepository _serviceRepository;

  RateServiceUseCase(this._serviceRepository);

  @override
  Future<DataState<ServiceEntity>> call({RateServiceParams? params}) async {
    if (params == null) {
      return DataFailed(exception: Exception('Invalid params for rating.'));
    }
    params.service.rate(params.stars);
    return _serviceRepository.updateService(params.service);
  }
}

class RateServiceParams {
  final ServiceEntity service;
  final int stars;
  RateServiceParams(this.service, this.stars);
}
