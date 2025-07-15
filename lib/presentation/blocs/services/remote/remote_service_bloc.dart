import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/domain/usecases/get_services.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_service_event.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_service_state.dart';

class RemoteServicesBloc
    extends Bloc<RemoteServicesEvent, RemoteServicesState> {
  final GetServicesUseCase _getServicesUseCase;

  RemoteServicesBloc(this._getServicesUseCase)
    : super(const RemoteServicesLoading()) {
    on<GetServices>(onGetServices);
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
}
