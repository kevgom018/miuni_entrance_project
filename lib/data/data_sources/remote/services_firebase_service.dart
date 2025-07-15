import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/data/models/service.dart';

class ServicesFirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // TODO: add remaining CRUD functionalities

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
}
