import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/core/usecase/usecase.dart';
import 'package:miuni_entrance_project/domain/entities/service.dart';
import 'package:miuni_entrance_project/domain/repositories/service_repository.dart';

class UpdateServiceUseCase
    implements UseCase<DataState<ServiceEntity>, ServiceEntity> {
  final ServiceRepository _serviceRepository;

  UpdateServiceUseCase(this._serviceRepository);

  @override
  Future<DataState<ServiceEntity>> call({ServiceEntity? params}) {
    return _serviceRepository.updateService(params!);
  }
}
