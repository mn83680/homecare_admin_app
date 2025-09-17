// lib/features/user_management/presentation/widgets/user_data_table.dart

import 'package:flutter/material.dart';
import '../../../../../core/colors.dart';
import '../../domain/entities/user_entity.dart';

class UserDataTable extends StatelessWidget {
  final List<UserEntity> users;
  final Function(int) onDelete;

  const UserDataTable({super.key, required this.users, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          headingRowColor: MaterialStateProperty.resolveWith<Color?>(
                (Set<MaterialState> states) {
              return AppColors.mainColoer.withOpacity(0.1);
            },
          ),
          columns: const [
            DataColumn(label: Text('الاسم')),
            DataColumn(label: Text('البريد الإلكتروني')),
            DataColumn(label: Text('الهاتف')),
            DataColumn(label: Text('الدور')),
            DataColumn(label: Text('نشط')),
            DataColumn(label: Text('إجراءات')),
          ],
          rows: users.map((user) {
            return DataRow(
              cells: [
                DataCell(Text('${user.firstName} ${user.lastName}')),
                DataCell(Text(user.email)),
                DataCell(Text(user.phone)),
                DataCell(Text(user.role)),
                DataCell(
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: user.active ? Colors.green[100] : Colors.red[100],
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      user.active ? 'نعم' : 'لا',
                      style: TextStyle(
                        color: user.active ? Colors.green[800] : Colors.red[800],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                DataCell(
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => onDelete(user.id),
                        tooltip: 'حذف المستخدم',
                      ),
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.blue),
                        onPressed: () {
                          // TODO: Implement edit dialog
                        },
                        tooltip: 'تعديل',
                      ),
                    ],
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}