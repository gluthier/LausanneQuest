part of 'geolocation_bloc.dart';

enum GeolocationStatus { initial, loading, success, failure }

class GeolocationState extends Equatable {
  const GeolocationState({this.status = GeolocationStatus.initial, this.latitude = 0, this.longitude = 0});

  final GeolocationStatus status;
  final double latitude;
  final double longitude;

  @override
  List<Object> get props => [status, latitude, longitude];
}