import '../models/geolocation.dart';
import '../api/geolocation_api.dart';

enum GeolocationAccuracy { lowest, low, medium, high, best, bestForNavigation, reduced }

class GeolocationRepository {
  const GeolocationRepository({required GeolocationAPI geolocationAPI})
    : _geolocationAPI = geolocationAPI;

  final GeolocationAPI _geolocationAPI;
  Stream<Geolocation> getGeolocationStream() => _geolocationAPI.getGeolocationStream();
}