import 'package:flutter/material.dart';

class RoleBadge extends StatelessWidget {
  final String role;

  const RoleBadge({required this.role});

  Color getColor() {
    switch (role) {
      case 'مشرف نظام':
        return Colors.red;
      case 'مدير':
        return Colors.orange;
      case 'موظف':
      default:
        return Colors.green;
    }
  }

  IconData getIcon() {
    switch (role) {
      case 'مشرف نظام':
        return Icons.security;
      case 'مدير':
        return Icons.manage_accounts;
      case 'موظف':
      default:
        return Icons.person;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(getIcon(), color: Colors.white, size: 18),
      label: Text(role, style: TextStyle(color: Colors.white)),
      backgroundColor: getColor(),
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    );
  }
}