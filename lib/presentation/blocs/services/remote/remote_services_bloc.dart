import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/domain/usecases/remote/services/fetch_services.dart';
import 'package:miuni_entrance_project/domain/usecases/remote/services/fetch_filtered_services.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_services_event.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_services_state.dart';

class RemoteServicesBloc
    extends Bloc<RemoteServicesEvent, RemoteServicesState> {
  final FetchServicesUseCase _fetchServicesUseCase;
  final FetchFilteredServicesUseCase _fetchFilteredServicesUseCase;

  RemoteServicesBloc(
    this._fetchServicesUseCase,
    this._fetchFilteredServicesUseCase,
  ) : super(const RemoteServicesLoading()) {
    on<FetchServices>(onFetchServices);
    on<SearchServices>(onSearchServices);
  }

  void onSearchServices(
    SearchServices event,
    Emitter<RemoteServicesState> emit,
  ) async {
    emit(const RemoteServicesLoading());
    final dataState = await _fetchFilteredServicesUseCase(
      params: FilterParams(field: event.field, value: event.value),
    );

    if (dataState is DataSuccess) {
      emit(RemoteServicesSuccess(dataState.data!));
    } else if (dataState is DataFailed) {
      emit(RemoteServicesFailure(dataState.exception!));
    }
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
}
