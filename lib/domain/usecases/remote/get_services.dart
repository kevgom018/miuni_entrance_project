import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/core/usecase/usecase.dart';
import 'package:miuni_entrance_project/domain/entities/service.dart';
import 'package:miuni_entrance_project/domain/repositories/service_repository.dart';

class GetServicesUseCase
    implements UseCase<DataState<List<ServiceEntity>>, void> {
  final ServiceRepository _serviceRepository;

  GetServicesUseCase(this._serviceRepository);

  @override
  Future<DataState<List<ServiceEntity>>> call({void params}) {
    return _serviceRepository.getAllServices();
  }
}
