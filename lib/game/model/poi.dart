import 'package:latlong2/latlong.dart';

class POI {
  final int index;
  final String chapter;
  final String locationName;
  final LatLng location;
  final String description;
  final bool isVisited;

  POI(
      this.index,
      this.chapter,
      this.locationName,
      this.location,
      this.description, {
        this.isVisited = false,
      });

  POI copyWith({bool? isVisited}) {
    return POI(
      index,
      chapter,
      locationName,
      location,
      description,
      isVisited: isVisited ?? this.isVisited,
    );
  }
}
