import 'package:miuni_entrance_project/data/models/service.dart';

abstract class RemoteServicesEvent {
  const RemoteServicesEvent();
}

class GetServices extends RemoteServicesEvent {
  const GetServices();
}

class SaveService extends RemoteServicesEvent {
  final ServiceModel service;
  const SaveService({required this.service});
}

class DeleteService extends RemoteServicesEvent {
  final String serviceId;
  const DeleteService({required this.serviceId});
}

class EditService extends RemoteServicesEvent {
  final String serviceId;
  final ServiceModel service;
  const EditService({required this.serviceId, required this.service});
}
