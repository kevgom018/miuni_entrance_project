import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/domain/usecases/remote/create_service.dart';
import 'package:miuni_entrance_project/domain/usecases/remote/delete_service.dart';
import 'package:miuni_entrance_project/domain/usecases/remote/fetch_services.dart';
import 'package:miuni_entrance_project/domain/usecases/remote/rate_service.dart';
import 'package:miuni_entrance_project/domain/usecases/remote/update_service.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_service_event.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_service_state.dart';

class RemoteServicesBloc
    extends Bloc<RemoteServicesEvent, RemoteServicesState> {
  final FetchServicesUseCase _fetchServicesUseCase;
  final CreateServiceUseCase _createServiceUseCase;
  final UpdateServiceUseCase _updateServiceUseCase;
  final DeleteServiceUseCase _deleteServiceUseCase;
  final RateServiceUseCase _rateServiceUseCase;

  RemoteServicesBloc(
    this._fetchServicesUseCase,
    this._createServiceUseCase,
    this._updateServiceUseCase,
    this._deleteServiceUseCase,
    this._rateServiceUseCase,
  ) : super(const RemoteServicesLoading()) {
    on<FetchServices>(onFetchServices);
    on<CreateService>(onCreateService);
    on<UpdateService>(onEditService);
    on<DeleteService>(onDeleteService);
    on<RateService>(onRateService);
  }

  void onFetchServices(
    FetchServices event,
    Emitter<RemoteServicesState> emit,
  ) async {
    emit(const RemoteServicesLoading());
    final dataState = await _fetchServicesUseCase();

    if (dataState is DataSuccess) {
      emit(RemoteServicesSuccess(dataState.data!));
    } else if (dataState is DataFailed) {
      emit(RemoteServicesFailure(dataState.exception!));
    }
  }

  void onCreateService(
    CreateService event,
    Emitter<RemoteServicesState> emit,
  ) async {
    final dataState = await _createServiceUseCase(params: event.service);
    if (dataState is DataSuccess) {
      add(const FetchServices());
    } else if (dataState is DataFailed) {
      throw dataState.exception!;
    }
  }

  void onEditService(
    UpdateService event,
    Emitter<RemoteServicesState> emit,
  ) async {
    final dataState = await _updateServiceUseCase(params: event.service);
    if (dataState is DataSuccess) {
      add(const FetchServices());
    } else if (dataState is DataFailed) {
      throw dataState.exception!;
    }
  }

  void onDeleteService(
    DeleteService event,
    Emitter<RemoteServicesState> emit,
  ) async {
    final dataState = await _deleteServiceUseCase(params: event.service);
    if (dataState is DataSuccess) {
      add(const FetchServices());
    } else if (dataState is DataFailed) {
      throw dataState.exception!;
    }
  }

  void onRateService(
    RateService event,
    Emitter<RemoteServicesState> emit,
  ) async {
    final dataState = await _rateServiceUseCase(
      params: RateServiceParams(event.service, event.rating),
    );
    if (dataState is DataSuccess) {
      add(const FetchServices());
    } else if (dataState is DataFailed) {
      throw dataState.exception!;
    }
  }
}
