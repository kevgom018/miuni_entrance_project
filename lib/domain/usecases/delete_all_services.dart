import 'package:miuni_entrance_project/core/usecase/usecase.dart';
import 'package:miuni_entrance_project/domain/repositories/service_repository.dart';

class DeleteAllServicesUseCase implements UseCase<void, void> {
  final ServiceRepository _serviceRepository;

  DeleteAllServicesUseCase(this._serviceRepository);

  @override
  Future<void> call({void params}) {
    return _serviceRepository.deleteAllServices();
  }
}
