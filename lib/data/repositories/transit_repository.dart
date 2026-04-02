import 'dart:async';
import '../models/trip_option.dart';
import '../models/route_stop.dart';
import '../models/user_profile.dart';

class TransitRepository {
  Future<UserProfile> login({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(seconds: 2));

    if (email.trim().toLowerCase() == 'student@test.com' &&
        password.trim() == '123456') {
      return UserProfile(
        name: 'Deep',
        email: email.trim(),
      );
    }

    throw Exception('Invalid email or password');
  }

  Future<List<String>> fetchNearbyRoutes() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return ['Bus 12', 'Tram 3', 'Bus 45', 'Express A', 'Bus 45'];
  }

  Future<List<TripOption>> fetchTripOptions({
    required String from,
    required String to,
    required String filter,
  }) async {
    await Future.delayed(const Duration(seconds: 1));

    final all = [
      TripOption(
        id: '1',
        from: from,
        to: to,
        durationMinutes: 32,
        transfers: 1,
        arrivalTime: '8:45 AM',
        lineLabel: 'Bus 12 → Tram 3',
        recommended: true,
      ),
      TripOption(
        id: '2',
        from: from,
        to: to,
        durationMinutes: 45,
        transfers: 0,
        arrivalTime: '9:00 AM',
        lineLabel: 'Express A',
      ),
      TripOption(
        id: '3',
        from: from,
        to: to,
        durationMinutes: 28,
        transfers: 2,
        arrivalTime: '8:30 AM',
        lineLabel: 'Bus 45 → Bus 12',
      ),
    ];

    if (filter == 'Few transfers') {
      return all.where((trip) => trip.transfers <= 1).toList();
    } else if (filter == 'Cheapest') {
      return [all[1], all[0]];
    } else {
      return all;
    }
  }

  Future<List<RouteStop>> fetchRouteStops() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      RouteStop(name: 'Main Street & 3rd', time: '10:08 AM'),
      RouteStop(name: 'Main Street & 3rd', time: '10:08 AM'),
      RouteStop(name: 'Grand Ave & Elm', time: '10:22 AM'),
      RouteStop(name: 'Civic Center Plaza', time: '10:15 AM', isCurrent: true),
      RouteStop(name: 'Grand Ave', time: '10:22 AM'),
      RouteStop(name: 'Union Station', time: '10:30 AM'),
    ];
  }
}