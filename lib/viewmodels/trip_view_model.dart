import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/trip.dart';
import '../services/trip_repository.dart';

//trip at home page
class TripViewModel extends ChangeNotifier {
  final TripRepository _repo;
  final FirebaseAuth _auth;

  TripViewModel({TripRepository? repo, FirebaseAuth? auth})
      : _repo = repo ?? TripRepository(),
        _auth = auth ?? FirebaseAuth.instance;

  String get uid => _auth.currentUser!.uid;

  Stream<QuerySnapshot<Map<String, dynamic>>> get tripsStream =>
      _repo.streamTrips(uid);

  Trip tripFromDoc(Map<String, dynamic> data) {
    return Trip(
      title: (data['title'] ?? '').toString(),
      notes: (data['notes'] ?? '').toString(),
      startDate: (data['startDate'] ?? 'Not specified').toString(),
      endDate: (data['endDate'] ?? 'Not specified').toString(),
    );
  }

  Future<void> add(Trip trip) => _repo.addTrip(uid, trip);

  Future<void> update(String docId, Trip trip) =>
      _repo.updateTrip(uid, docId, trip);

  Future<void> remove(String docId) => _repo.deleteTrip(uid, docId);

  Future<void> logout() => _auth.signOut();
}
