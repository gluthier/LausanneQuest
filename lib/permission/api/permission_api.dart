import 'package:lausanne_quest/permission/bloc/permission_bloc.dart';
import 'package:lausanne_quest/permission/models/permission.dart';

abstract class PermissionAPI {
  Future<Permission> requestPermission(PermissionType permissionType);
  Future<Permission> checkPermissionStatus(PermissionType permissionType);
}