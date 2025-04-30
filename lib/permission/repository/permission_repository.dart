import 'package:lausanne_quest/permission/models/permission.dart';
import 'package:lausanne_quest/permission/api/permission_api.dart';
import 'package:lausanne_quest/permission/bloc/permission_bloc.dart';

class PermissionRepository {
  const PermissionRepository({required PermissionAPI permissionAPI})
      : _permissionAPI = permissionAPI;

  final PermissionAPI _permissionAPI;

  Future<Permission> requestPermission(PermissionType permissionType) =>
      _permissionAPI.requestPermission(permissionType);

  Future<Permission> checkPermissionStatus(PermissionType permissionType) =>
      _permissionAPI.checkPermissionStatus(permissionType);
}