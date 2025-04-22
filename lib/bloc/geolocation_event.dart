part of 'geolocation_bloc.dart';

abstract class GeolocationEvent extends Equatable {
  const GeolocationEvent();

  @override
  List<Object> get props => [];
}

class GeolocationSubscriptionRequested extends GeolocationEvent {
  const GeolocationSubscriptionRequested();
}