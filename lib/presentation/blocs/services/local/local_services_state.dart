import 'package:equatable/equatable.dart';
import 'package:miuni_entrance_project/domain/entities/service.dart';

abstract class LocalServicesState extends Equatable {
  final List<ServiceEntity> services;
  final Exception? exception;

  const LocalServicesState({required this.services, this.exception});

  @override
  List<Object?> get props => [services];
}

class LocalServicesLoading extends LocalServicesState {
  const LocalServicesLoading() : super(services: const []);
}

class LocalServicesDone extends LocalServicesState {
  const LocalServicesDone({required super.services});
}

class LocalServicesError extends LocalServicesState {
  const LocalServicesError({required super.exception})
    : super(services: const []);
}
