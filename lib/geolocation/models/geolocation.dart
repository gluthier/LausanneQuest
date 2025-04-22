class Geolocation {
  double latitude;
  double longitude;

  Geolocation({required this.latitude, required this.longitude});
}

class DefaultGeolocation extends Geolocation {
  DefaultGeolocation(): super(latitude: 0, longitude: 0);
}