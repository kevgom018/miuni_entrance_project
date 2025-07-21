import 'package:bloc/bloc.dart';
import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/data/models/service.dart';
import 'package:miuni_entrance_project/domain/usecases/remote/services/create_service.dart';
import 'package:miuni_entrance_project/domain/usecases/remote/services/delete_service.dart';
import 'package:miuni_entrance_project/domain/usecases/remote/services/fetch_service.dart';
import 'package:miuni_entrance_project/domain/usecases/remote/services/rate_service.dart';
import 'package:miuni_entrance_project/domain/usecases/remote/services/update_service.dart';
import 'package:miuni_entrance_project/presentation/cubits/service/service_state.dart';

class ServiceCubit extends Cubit<ServiceState> {
  final CreateServiceUseCase _createServiceUseCase;
  final FetchServiceUseCase _fetchServiceUseCase;
  final UpdateServiceUseCase _updateServiceUseCase;
  final DeleteServiceUseCase _deleteServiceUseCase;
  final RateServiceUseCase _rateServiceUseCase;

  ServiceCubit(
    this._createServiceUseCase,
    this._fetchServiceUseCase,
    this._updateServiceUseCase,
    this._deleteServiceUseCase,
    this._rateServiceUseCase,
  ) : super(ServiceIdle());

  // CRUD operations
  Future<void> createService(ServiceModel service) async {
    await _createServiceUseCase(params: service);
    emit(ServiceIdle());
  }

  Future<void> fetchService(ServiceModel service) async {
    final dataState = await _fetchServiceUseCase(params: service);
    if (dataState is DataSuccess) {
      emit(ServiceViewing(service: ServiceModel.fromEntity(dataState.data!)));
    } else {
      emit(ServiceIdle());
    }
  }

  void viewService(ServiceModel service) {
    emit(ServiceViewing(service: service));
  }

  Future<void> updateService(ServiceModel service) async {
    final dataState = await _updateServiceUseCase(params: service);
    if (dataState is DataSuccess) {
      emit(ServiceViewing(service: ServiceModel.fromEntity(dataState.data!)));
    } else {
      emit(ServiceViewing(service: service));
    }
  }

  Future<void> deleteService(ServiceModel service) async {
    await _deleteServiceUseCase(params: service);
    emit(ServiceIdle());
  }

  // Other operations
  Future<void> rateService(ServiceModel service, int rating) async {
    await fetchService(service);
    if (state is ServiceViewing) {
      final ratedServiceState = await _rateServiceUseCase(
        params: RateServiceParams(state.service!, rating),
      );
      if (ratedServiceState is DataSuccess) {
        emit(
          ServiceViewing(
            service: ServiceModel.fromEntity(ratedServiceState.data!),
          ),
        );
      } else {
        emit(ServiceViewing(service: service));
      }
    } else {
      emit(ServiceViewing(service: service));
    }
  }
}
