// lib/user_management/presentation/widgets/user_card.dart
import 'package:flutter/material.dart';
import '../../domain/entities/user_entity.dart';

class UserCard extends StatelessWidget {
  final UserEntity user;
  final VoidCallback onTap;

  const UserCard({super.key, required this.user, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white, // مثال على استخدام لون أزرق فاتح
      child: ListTile(
        title: Text('${user.firstName} ${user.lastName}'),
        subtitle: Text(user.email),
        trailing: Chip(
          label: Text(user.role),
          backgroundColor: user.active ? Colors.green[100] : Colors.red[100],
          labelStyle: TextStyle(color: user.active ? Colors.green[800] : Colors.red[800]),
        ),
        onTap: onTap,
      ),
    );
  }
}