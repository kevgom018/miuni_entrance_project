import 'package:equatable/equatable.dart';
import 'package:miuni_entrance_project/data/models/service.dart';

abstract class LocalServicesEvent extends Equatable {
  final ServiceModel? service;
  const LocalServicesEvent({this.service});

  @override
  List<Object?> get props => [service];
}

class GetSavedServices extends LocalServicesEvent {
  const GetSavedServices();
}

class SaveService extends LocalServicesEvent {
  const SaveService({required super.service});
}

class RemoveService extends LocalServicesEvent {
  const RemoveService({required super.service});
}

class RemoveAllServices extends LocalServicesEvent {
  const RemoveAllServices();
}
