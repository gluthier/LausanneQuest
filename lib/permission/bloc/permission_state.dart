part of 'permission_bloc.dart';

enum PermissionStatus {
  loading,
  granted,
  denied,
  restricted,
  limited,
  provisional,
  permanentlyDenied,
  failure,
  unknown
}

enum PermissionType { unknown, locationWhenInUse }

class PermissionState extends Equatable {
  const PermissionState({
    this.status = PermissionStatus.unknown,
    this.type = PermissionType.unknown
  });

  final PermissionStatus status;
  final PermissionType type;

  @override
  List<Object> get props => [type, status];
}