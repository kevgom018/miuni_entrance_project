import 'package:miuni_entrance_project/core/usecase/usecase.dart';
import 'package:miuni_entrance_project/domain/entities/service.dart';
import 'package:miuni_entrance_project/domain/repositories/service_repository.dart';

class GetSavedServicesUseCase implements UseCase<List<ServiceEntity>, void> {
  final ServiceRepository _serviceRepository;

  GetSavedServicesUseCase(this._serviceRepository);

  @override
  Future<List<ServiceEntity>> call({void params}) {
    return _serviceRepository.getSavedServices();
  }
}
