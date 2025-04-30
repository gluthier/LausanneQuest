import 'package:lausanne_quest/permission/api/permission_api.dart';
import 'package:permission_handler/permission_handler.dart' as permission_handler;
import 'package:lausanne_quest/permission/bloc/permission_bloc.dart';
import 'package:lausanne_quest/permission/models/permission.dart';

permission_handler.Permission mapPermissionType(PermissionType permissionType) {
  final Map<PermissionType, permission_handler.Permission> permissionMap =  {
    PermissionType.locationWhenInUse: permission_handler.Permission.locationWhenInUse,
  };

  return permissionMap[permissionType] ?? permission_handler.Permission.unknown;
}

PermissionStatus mapPermissionHandlerStatus(permission_handler.PermissionStatus status) {
  final Map<permission_handler.PermissionStatus, PermissionStatus> statusMap = {
    permission_handler.PermissionStatus.granted: PermissionStatus.granted,
    permission_handler.PermissionStatus.denied: PermissionStatus.denied,
    permission_handler.PermissionStatus.restricted: PermissionStatus.restricted,
    permission_handler.PermissionStatus.limited: PermissionStatus.limited,
    permission_handler.PermissionStatus.provisional: PermissionStatus.provisional,
    permission_handler.PermissionStatus.permanentlyDenied: PermissionStatus.permanentlyDenied,
  };

  return statusMap[status] ?? PermissionStatus.unknown;
}

class PermissionHandlerAPI extends PermissionAPI {
  PermissionHandlerAPI();

  @override
  Future<Permission> requestPermission(PermissionType permissionType) async {
    try {
      permission_handler.Permission permission = mapPermissionType(permissionType);
      PermissionStatus permissionStatus = mapPermissionHandlerStatus(await permission.request());
      return Permission(permissionType: permissionType, permissionStatus: permissionStatus);
    } catch (e) {
      print('Error in permission repository: $e');
      return Permission(permissionType: permissionType, permissionStatus: PermissionStatus.failure);
    }
  }

  @override
  Future<Permission> checkPermissionStatus(PermissionType permissionType) async {
    try {
      final permission_handler.Permission permission =
          mapPermissionType(permissionType);
      // Query the OS for current status without prompting
      final raw = await permission.status;
      final status = mapPermissionHandlerStatus(raw);
      return Permission(
        permissionType: permissionType,
        permissionStatus: status,
      );
    } catch (e) {
      print('Error checking permission status: $e');
      return Permission(
        permissionType: permissionType,
        permissionStatus: PermissionStatus.failure,
      );
    }
  }
}