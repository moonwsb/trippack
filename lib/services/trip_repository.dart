import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/trip.dart';

/// Firestore and trip

class TripRepository {
  final FirebaseFirestore _db;

  TripRepository({FirebaseFirestore? db}) : _db = db ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _tripsRef(String uid) {
    return _db.collection('users').doc(uid).collection('trips');
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> streamTrips(String uid) {
    return _tripsRef(uid).orderBy('createdAt', descending: true).snapshots();
  }

  Future<void> addTrip(String uid, Trip trip) async {
    await _tripsRef(uid).add({
      'title': trip.title,
      'notes': trip.notes,
      'startDate': trip.startDate,
      'endDate': trip.endDate,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> updateTrip(String uid, String docId, Trip trip) async {
    await _tripsRef(uid).doc(docId).update({
      'title': trip.title,
      'notes': trip.notes,
      'startDate': trip.startDate,
      'endDate': trip.endDate,
    });
  }

  Future<void> deleteTrip(String uid, String docId) async {
    await _tripsRef(uid).doc(docId).delete();
  }
}
