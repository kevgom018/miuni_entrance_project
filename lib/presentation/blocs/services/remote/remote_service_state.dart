import 'package:equatable/equatable.dart';
import 'package:miuni_entrance_project/domain/entities/service.dart';

abstract class RemoteServicesState extends Equatable {
  final List<ServiceEntity>? services;
  final Exception? exception;

  const RemoteServicesState({this.services, this.exception});

  @override
  List<Object?> get props => [services!, exception!];
}

class RemoteServicesLoading extends RemoteServicesState {
  const RemoteServicesLoading();
}

class RemoteServicesSuccess extends RemoteServicesState {
  const RemoteServicesSuccess(List<ServiceEntity> services)
    : super(services: services);
}

class RemoteServicesFailure extends RemoteServicesState {
  const RemoteServicesFailure(Exception exception)
    : super(exception: exception);
}
