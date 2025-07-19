import 'package:hive/hive.dart';
import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/data/models/service.dart';

class AppDatabase {
  final Box servicesBox;

  AppDatabase({required this.servicesBox});

  Future<DataState<int>> removeAllServices() async {
    try {
      final int removeCnt = await servicesBox.clear();
      return DataSuccess(data: removeCnt);
    } on Exception catch (e) {
      return DataFailed(exception: e);
    }
  }

  Future<DataState<void>> removeService(ServiceModel service) async {
    try {
      await servicesBox.delete(service.id);
      return DataSuccess(data: null);
    } on Exception catch (e) {
      return DataFailed(exception: e);
    }
  }

  Future<DataState<List<ServiceModel>>> getSavedServices() async {
    try {
      final List<ServiceModel> services = servicesBox.values
          .map((e) => ServiceModel.fromJson(Map<String, dynamic>.from(e)))
          .toList();
      return DataSuccess(data: services);
    } on Exception catch (e) {
      return DataFailed(exception: e);
    }
  }

  Future<DataState<void>> saveService(ServiceModel service) async {
    try {
      Map serviceJson = service.toJson()
        ..addAll({
          'workerName': service.workerName,
          'phone': service.contactNumber,
          'photoUrl': service.photoUrl,
        });

      await servicesBox.put(service.id, serviceJson);
      return DataSuccess(data: null);
    } on Exception catch (e) {
      return DataFailed(exception: e);
    }
  }
}
