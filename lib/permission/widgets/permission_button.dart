import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lausanne_quest/permission/bloc/permission_bloc.dart';

class PermissionRequestButton extends StatelessWidget {
  const PermissionRequestButton({super.key, required this.text, required this.permissionType});

  final String text;
  final PermissionType permissionType;

  void _requestPermission(BuildContext context) {
    context
        .read<PermissionBloc>()
        .add(PermissionRequested(permissionType));
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        _requestPermission(context);
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.lightGreen,
        padding: EdgeInsets.symmetric(horizontal: 60, vertical: 15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 18, color: Colors.black),
      ),
    );
  }
}