import 'package:miuni_entrance_project/data/models/service.dart';

abstract class ServiceState {
  final ServiceModel? service;
  ServiceState({this.service});
}

class ServiceIdle extends ServiceState {}

class ServiceViewing extends ServiceState {
  ServiceViewing({required super.service});
}
