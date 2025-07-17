import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/data/models/service.dart';

class ServicesFirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<DataState<List<ServiceModel>>> getAllServices() async {
    try {
      final querySnapshot = await _firestore.collection('services').get();

      List<ServiceModel> servicesList = [];
      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> user = await FirebaseFirestore.instance
            .collection('users')
            .doc(doc.data()['userId'])
            .get()
            .then((value) => value.data()!);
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

      return DataSuccess(data: servicesList);
    } on Exception catch (e) {
      return DataFailed(exception: e);
    }
  }

  Future<DataState<ServiceModel>> createService(ServiceModel service) async {
    try {
      await _firestore
          .collection('services')
          .add(service.toJson()..remove('id'));
      return DataSuccess(data: service);
    } on Exception catch (e) {
      return DataFailed(exception: e);
    }
  }

  Future<DataState<ServiceModel>> updateService(ServiceModel service) async {
    try {
      await _firestore
          .collection('services')
          .doc(service.id)
          .update(service.toJson()..remove('id'));
      return DataSuccess(data: service);
    } on Exception catch (e) {
      return DataFailed(exception: e);
    }
  }

  Future<DataState<void>> deleteService(String serviceId) async {
    try {
      await _firestore.collection('services').doc(serviceId).delete();
      return DataSuccess(data: null);
    } on Exception catch (e) {
      return DataFailed(exception: e);
    }
  }
}
