import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/core/usecase/usecase.dart';
import 'package:miuni_entrance_project/domain/entities/service.dart';
import 'package:miuni_entrance_project/domain/repositories/service_repository.dart';

class DeleteServiceUseCase implements UseCase<DataState<void>, ServiceEntity> {
  final ServiceRepository _serviceRepository;

  DeleteServiceUseCase(this._serviceRepository);

  @override
  Future<DataState<void>> call({ServiceEntity? params}) {
    return _serviceRepository.deleteService(params!);
  }
}
