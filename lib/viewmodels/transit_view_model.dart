import 'package:flutter/material.dart';
import '../data/models/route_stop.dart';
import '../data/models/trip_option.dart';
import '../data/repositories/transit_repository.dart';

class TransitViewModel extends ChangeNotifier {
  final TransitRepository repository;

  TransitViewModel(this.repository);

  bool isLoadingRoutes = false;
  bool isLoadingTrips = false;
  String? tripError;
  String selectedFilter = 'Fastest';

  List<String> nearbyRoutes = [];
  List<TripOption> tripOptions = [];
  List<RouteStop> routeStops = [];
  TripOption? selectedTrip;

  Future<void> loadHomeData() async {
    nearbyRoutes = await repository.fetchNearbyRoutes();
    notifyListeners();
  }

  Future<void> searchTrips({
    required String from,
    required String to,
  }) async {
    isLoadingTrips = true;
    tripError = null;
    notifyListeners();

    try {
      tripOptions = await repository.fetchTripOptions(
        from: from,
        to: to,
        filter: selectedFilter,
      );
      selectedTrip = tripOptions.isNotEmpty ? tripOptions.first : null;
    } catch (e) {
      tripError = 'Unable to load trip options';
    }

    isLoadingTrips = false;
    notifyListeners();
  }

  void changeFilter(String filter) {
    selectedFilter = filter;
    notifyListeners();
  }

  void selectTrip(TripOption trip) {
    selectedTrip = trip;
    notifyListeners();
  }

  Future<void> loadRouteStops() async {
    isLoadingRoutes = true;
    notifyListeners();

    routeStops = await repository.fetchRouteStops();

    isLoadingRoutes = false;
    notifyListeners();
  }
}