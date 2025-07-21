import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/domain/usecases/remote/services/fetch_services.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_service_event.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_service_state.dart';

class RemoteServicesBloc
    extends Bloc<RemoteServicesEvent, RemoteServicesState> {
  final FetchServicesUseCase _fetchServicesUseCase;
  // TODO: add filtered search services use case

  RemoteServicesBloc(this._fetchServicesUseCase)
    : super(const RemoteServicesLoading()) {
    on<FetchServices>(onFetchServices);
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
