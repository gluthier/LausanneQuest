import '../models/geolocation.dart';

abstract class GeolocationAPI {
  Stream<Geolocation> getGeolocationStream();
}