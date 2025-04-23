import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:lausanne_quest/permission/repository/permission_repository.dart';

import '../models/permission.dart';

part 'permission_event.dart';
part 'permission_state.dart';

class PermissionBloc extends Bloc<PermissionEvent, PermissionState> {
  PermissionBloc({required PermissionRepository permissionRepository})
      : _permissionRepository = permissionRepository, super(PermissionState()) {
    on<PermissionRequested>(_onPermissionRequest);
  }

  final PermissionRepository _permissionRepository;

  Future<void> _onPermissionRequest(PermissionRequested event, Emitter<PermissionState> emit) async {
    Permission permission = await _permissionRepository.requestPermission(event.permissionType);
    emit(PermissionState(status: permission.permissionStatus, type: permission.permissionType));
  }
}