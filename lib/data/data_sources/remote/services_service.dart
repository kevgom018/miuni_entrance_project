import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/data/data_sources/remote/firebase_service.dart';
import 'package:miuni_entrance_project/data/models/service.dart';

class ServicesFirebaseService {
  late final FirebaseService _firebase;
  ServicesFirebaseService(this._firebase);

  Future<DataState<ServiceModel>> fetchService(String id) async {
    final serviceData = await _firebase.get('services', id);
    if (serviceData is DataFailed) {
      return DataFailed(exception: serviceData.exception);
    } else if (serviceData is DataSuccess) {
      final userData = await _firebase.get(
        'users',
        serviceData.data!.data()!['userId'],
      );
      if (userData is DataFailed) {
        return DataFailed(exception: userData.exception);
      } else if (userData is DataSuccess) {
        Map<String, dynamic> user = userData.data!.data()!;
        return DataSuccess(
          data: ServiceModel.fromJson(
            serviceData.data!.data()!..addAll({
              'id': serviceData.data!.id,
              'photoUrl': user['photoUrl'],
              'workerName': user['name'],
              'phone': user['phone'],
            }),
          ),
        );
      }
    }
    return DataFailed(exception: Exception('Fetching service failed.'));
  }

  Future<DataState<List<ServiceModel>>> fetchServicesByCategory(
    String field,
    dynamic value,
  ) async {
    final servicesData = await _firebase.fetchByQuery('services', field, value);

    if (servicesData is DataFailed) {
      return DataFailed(exception: servicesData.exception);
    } else if (servicesData is DataSuccess) {
      List<ServiceModel> servicesList = [];
      for (var doc in servicesData.data!.docs) {
        final userData = await _firebase.get('users', doc.data()['userId']);
        if (userData is DataFailed) {
          return DataFailed(exception: userData.exception);
        } else if (userData is DataSuccess) {
          Map<String, dynamic> user = userData.data!.data()!;
          servicesList.add(
            ServiceModel.fromJson(
              doc.data()..addAll({
                'id': doc.id,
                'userId': doc.data()['userId'],
                'photoUrl': user['photoUrl'],
                'workerName': user['name'],
                'phone': user['phone'],
              }),
            ),
          );
        }
      }
      return DataSuccess(data: servicesList);
    }
    return DataFailed(exception: Exception('Fetching services failed.'));
  }

  Future<DataState<List<ServiceModel>>> fetchServices() async {
    final servicesData = await _firebase.fetchAll('services');

    if (servicesData is DataFailed) {
      return DataFailed(exception: servicesData.exception);
    } else if (servicesData is DataSuccess) {
      List<ServiceModel> servicesList = [];
      for (var doc in servicesData.data!.docs) {
        final userData = await _firebase.get('users', doc.data()['userId']);
        if (userData is DataFailed) {
          return DataFailed(exception: userData.exception);
        } else if (userData is DataSuccess) {
          Map<String, dynamic> user = userData.data!.data()!;
          servicesList.add(
            ServiceModel.fromJson(
              doc.data()..addAll({
                'id': doc.id,
                'userId': doc.data()['userId'],
                'photoUrl': user['photoUrl'],
                'workerName': user['name'],
                'phone': user['phone'],
              }),
            ),
          );
        }
      }
      return DataSuccess(data: servicesList);
    }
    return DataFailed(exception: Exception('Fetching services failed.'));
  }

  Future<DataState<ServiceModel>> createService(ServiceModel service) async {
    final data = await _firebase.create('services', service.toJson());
    if (data is DataSuccess) {
      return DataSuccess(data: service);
    } else {
      return DataFailed(exception: data.exception);
    }
  }

  Future<DataState<ServiceModel>> updateService(ServiceModel service) async {
    final data = await _firebase.update('services', service.toJson());
    if (data is DataSuccess) {
      return DataSuccess(data: service);
    } else {
      return DataFailed(exception: data.exception);
    }
  }

  Future<DataState<void>> deleteService(String serviceId) async {
    final data = await _firebase.delete('services', serviceId);
    if (data is DataSuccess) {
      return DataSuccess(data: null);
    } else {
      return DataFailed(exception: data.exception);
    }
  }
}
