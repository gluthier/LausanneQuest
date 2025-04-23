import 'package:geolocator/geolocator.dart';
import 'package:lausanne_quest/geolocation/repository/geolocation_repository.dart';
import 'package:lausanne_quest/geolocation/models/geolocation.dart';
import 'geolocation_api.dart';

LocationAccuracy mapAccuracy(GeolocationAccuracy geolocationAccuracy) {
  final Map<GeolocationAccuracy, LocationAccuracy> accuracyMapper =  {
    GeolocationAccuracy.lowest: LocationAccuracy.lowest,
    GeolocationAccuracy.low: LocationAccuracy.low,
    GeolocationAccuracy.medium: LocationAccuracy.medium,
    GeolocationAccuracy.high: LocationAccuracy.high,
    GeolocationAccuracy.best: LocationAccuracy.best,
    GeolocationAccuracy.bestForNavigation: LocationAccuracy.bestForNavigation,
  };

  return accuracyMapper[geolocationAccuracy] ?? LocationAccuracy.medium;
}

class GeolocationGeolocatorAPI extends GeolocationAPI {
  GeolocationGeolocatorAPI({required GeolocationAccuracy accuracy, required int distanceFilter}):
      locationSettings = LocationSettings(
        accuracy: mapAccuracy(accuracy),
        distanceFilter: distanceFilter,
      );

  final LocationSettings locationSettings;

  @override
  Stream<Geolocation> getGeolocationStream() {
    return Geolocator.getPositionStream(locationSettings: locationSettings).asyncMap((Position? position) =>
      (position != null) ? Geolocation(longitude: position.longitude, latitude: position.latitude) : DefaultGeolocation()
    );
  }
}