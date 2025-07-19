import 'package:miuni_entrance_project/data/models/service.dart';

abstract class RemoteServicesEvent {
  const RemoteServicesEvent();
}

class FetchServices extends RemoteServicesEvent {
  const FetchServices();
}

class CreateService extends RemoteServicesEvent {
  final ServiceModel service;
  const CreateService({required this.service});
}

class DeleteService extends RemoteServicesEvent {
  final ServiceModel service;
  const DeleteService({required this.service});
}

class UpdateService extends RemoteServicesEvent {
  final ServiceModel service;
  const UpdateService({required this.service});
}

class RateService extends RemoteServicesEvent {
  final ServiceModel service;
  final int rating;
  const RateService({required this.service, required this.rating});
}
