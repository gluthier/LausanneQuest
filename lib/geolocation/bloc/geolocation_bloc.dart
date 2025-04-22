import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:lausanne_quest/geolocation/repository/geolocation_repository.dart';

part 'geolocation_event.dart';
part 'geolocation_state.dart';


class GeolocationBloc extends Bloc<GeolocationEvent, GeolocationState> {
  GeolocationBloc({required GeolocationRepository geolocationRepository})
      : _geolocationRepository = geolocationRepository, super(GeolocationState(latitude: 0, longitude: 0)) {
    on<GeolocationSubscriptionRequested>(_onGeolocationSubscriptionRequest);
  }

  final GeolocationRepository _geolocationRepository;

  Future<void> _onGeolocationSubscriptionRequest(GeolocationSubscriptionRequested event, Emitter<GeolocationState> emit) async {
    emit(GeolocationState(status: GeolocationStatus.loading));

    await emit.forEach(_geolocationRepository.getGeolocationStream(),
        onData: (geolocation) =>
            GeolocationState(status: GeolocationStatus.success, latitude: geolocation.latitude, longitude: geolocation.longitude),
        onError: (error, stackTrace) {
            // print('Geolocation Error: ${error.toString()}');
            // print('Stack Trace: $stackTrace');
            return GeolocationState(status: GeolocationStatus.failure);
        }
    );
  }
}

