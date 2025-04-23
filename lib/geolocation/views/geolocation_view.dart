import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lausanne_quest/geolocation/bloc/geolocation_bloc.dart';
import 'package:lausanne_quest/geolocation/widgets/geolocation.dart';
import 'package:lausanne_quest/geolocation/repository/geolocation_repository.dart';
import 'package:lausanne_quest/geolocation/api/geolocator_api.dart';
import 'package:provider/provider.dart';

class DemoMap extends StatelessWidget {
  const DemoMap({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => GeolocationBloc(
            geolocationRepository: GeolocationRepository(
                geolocationAPI: GeolocationGeolocatorAPI(accuracy: GeolocationAccuracy.high, distanceFilter: 50)
            ),
        )..add(const GeolocationSubscriptionRequested()),
        child: const GeolocationView(),
    );
  }
}

class GeolocationView extends StatelessWidget {
  const GeolocationView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GeolocationBloc, GeolocationState>(
        builder: (context, state) {
           if (state.status == GeolocationStatus.loading) {
             return const Center(
               child: CircularProgressIndicator(),
             );
           } else if (state.status == GeolocationStatus.failure) {
             return const Center(
               child: Text("Error getting geolocation!"),
             );
           } else {
             print("Position: ${state.longitude}, ${state.latitude}");
             return GeolocationWidget(longitude: state.longitude, latitude: state.latitude);
           }
        }
    );
  }
}