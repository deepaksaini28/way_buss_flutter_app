import 'package:flutter/material.dart';
import '../models/user.dart';

class RoleSelector extends StatelessWidget {
  final UserRole selectedRole;
  final ValueChanged<UserRole> onChanged;

  const RoleSelector({
    super.key,
    required this.selectedRole,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: UserRole.values.map((role) {
        final label = role.name[0].toUpperCase() + role.name.substring(1);
        return ChoiceChip(
          label: Text(label),
          selected: selectedRole == role,
          onSelected: (_) => onChanged(role),
        );
      }).toList(),
    );
  }
}
