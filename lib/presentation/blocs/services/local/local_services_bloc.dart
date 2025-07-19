import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/domain/usecases/local/get_saved_services.dart';
import 'package:miuni_entrance_project/domain/usecases/local/remove_all_services.dart';
import 'package:miuni_entrance_project/domain/usecases/local/remove_service.dart';
import 'package:miuni_entrance_project/domain/usecases/local/save_service.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/local/local_services_event.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/local/local_services_state.dart';

class LocalServicesBloc extends Bloc<LocalServicesEvent, LocalServicesState> {
  final GetSavedServicesUseCase _getSavedServicesUseCase;
  final SaveServiceUseCase _saveServiceUseCase;
  final RemoveServiceUseCase _removeServiceUseCase;
  final RemoveAllServicesUseCase _removeAllServicesUseCase;

  LocalServicesBloc(
    this._getSavedServicesUseCase,
    this._saveServiceUseCase,
    this._removeServiceUseCase,
    this._removeAllServicesUseCase,
  ) : super(const LocalServicesLoading()) {
    on<GetSavedServices>(onGetSavedServices);
    on<SaveService>(onSaveService);
    on<RemoveService>(onRemoveService);
    on<RemoveAllServices>(onRemoveAllServices);
  }

  void onGetSavedServices(
    GetSavedServices event,
    Emitter<LocalServicesState> emit,
  ) async {
    emit(const LocalServicesLoading());
    final dataState = await _getSavedServicesUseCase();

    if (dataState is DataSuccess) {
      emit(LocalServicesDone(services: dataState.data!));
    } else if (dataState is DataFailed) {
      emit(LocalServicesError(exception: dataState.exception!));
    }
  }

  void onSaveService(
    SaveService event,
    Emitter<LocalServicesState> emit,
  ) async {
    final dataState = await _saveServiceUseCase(params: event.service);
    if (dataState is DataSuccess) {
      add(const GetSavedServices());
    } else if (dataState is DataFailed) {
      throw dataState.exception!;
    }
  }

  void onRemoveService(
    RemoveService event,
    Emitter<LocalServicesState> emit,
  ) async {
    final dataState = await _removeServiceUseCase(params: event.service);
    if (dataState is DataSuccess) {
      add(const GetSavedServices());
    } else if (dataState is DataFailed) {
      throw dataState.exception!;
    }
  }

  void onRemoveAllServices(
    RemoveAllServices event,
    Emitter<LocalServicesState> emit,
  ) async {
    final dataState = await _removeAllServicesUseCase(params: event.service);
    if (dataState is DataSuccess) {
      add(const GetSavedServices());
    } else if (dataState is DataFailed) {
      throw dataState.exception!;
    }
  }
}
