
import 'package:flutter/material.dart';
import '../models/trip_model.dart';

class TripService {
  static final ValueNotifier<List<Trip>> trips =
  ValueNotifier<List<Trip>>([]);

  static void addTrip(Trip trip) {
    trips.value = [...trips.value, trip];
  }

  static void removeTrip(int index) {
    final updatedTrips = List<Trip>.from(trips.value);
    updatedTrips.removeAt(index);
    trips.value = updatedTrips;
  }
}
