import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/core/usecase/usecase.dart';
import 'package:miuni_entrance_project/domain/repositories/service_repository.dart';

class RemoveAllServicesUseCase implements UseCase<void, void> {
  final ServiceRepository _serviceRepository;

  RemoveAllServicesUseCase(this._serviceRepository);

  @override
  Future<DataState<void>> call({void params}) {
    return _serviceRepository.removeAllServices();
  }
}
