import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/domain/usecases/remote/create_service.dart';
import 'package:miuni_entrance_project/domain/usecases/remote/delete_service.dart';
import 'package:miuni_entrance_project/domain/usecases/remote/get_services.dart';
import 'package:miuni_entrance_project/domain/usecases/remote/update_service.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_service_event.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_service_state.dart';

class RemoteServicesBloc
    extends Bloc<RemoteServicesEvent, RemoteServicesState> {
  final GetServicesUseCase _getServicesUseCase;
  final CreateServiceUseCase _createServiceUseCase;
  final UpdateServiceUseCase _updateServiceUseCase;
  final DeleteServiceUseCase _deleteServiceUseCase;

  RemoteServicesBloc(
    this._getServicesUseCase,
    this._createServiceUseCase,
    this._updateServiceUseCase,
    this._deleteServiceUseCase,
  ) : super(const RemoteServicesLoading()) {
    on<GetServices>(onGetServices);
    on<CreateService>(onCreateService);
    on<UpdateService>(onEditService);
    on<DeleteService>(onDeleteService);
  }

  void onGetServices(
    GetServices event,
    Emitter<RemoteServicesState> emit,
  ) async {
    emit(const RemoteServicesLoading());
    final dataState = await _getServicesUseCase();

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
      add(const GetServices());
    } else if (dataState is DataSuccess) {
      throw dataState.exception!;
    }
  }

  void onEditService(
    UpdateService event,
    Emitter<RemoteServicesState> emit,
  ) async {
    final dataState = await _updateServiceUseCase(params: event.service);
    if (dataState is DataSuccess) {
      add(const GetServices());
    } else if (dataState is DataSuccess) {
      throw dataState.exception!;
    }
  }

  void onDeleteService(
    DeleteService event,
    Emitter<RemoteServicesState> emit,
  ) async {
    final dataState = await _deleteServiceUseCase(params: event.service);
    if (dataState is DataSuccess) {
      add(const GetServices());
    } else if (dataState is DataSuccess) {
      throw dataState.exception!;
    }
  }
}
