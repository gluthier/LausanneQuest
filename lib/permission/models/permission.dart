import 'package:lausanne_quest/permission/bloc/permission_bloc.dart';

class Permission {
  PermissionType permissionType;
  PermissionStatus permissionStatus;

  Permission({required this.permissionType, required this.permissionStatus});
}