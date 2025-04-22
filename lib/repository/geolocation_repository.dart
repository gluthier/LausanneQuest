import '../models/geolocation.dart';
import '../geolocation_api/geolocation_api.dart';

enum GeolocationAccuracy { lowest, low, medium, high, best, bestForNavigation, reduced }

/// The Repository return data coming from a DataProvider
/// In our app the DataProvider is todosApi which return
/// some mock data. In a real world app, the data comes from
/// local database or web api.
class GeolocationRepository {
  const GeolocationRepository({required GeolocationAPI geolocationAPI})
    : _geolocationAPI = geolocationAPI;

  final GeolocationAPI _geolocationAPI;
  Stream<Geolocation> getGeolocationStream() => _geolocationAPI.getGeolocationStream();
}