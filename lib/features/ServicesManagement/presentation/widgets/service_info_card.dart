// lib/features/services_management/presentation/widgets/service_info_card.dart

import 'package:flutter/material.dart';
import '../../domain/entities/ServiceEntity.dart'; // تأكد من أن المسار صحيح

class ServiceInfoCard extends StatelessWidget {
  final ServiceEntity service;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const ServiceInfoCard({
    super.key,
    required this.service,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white, // الخلفية بيضاء
      surfaceTintColor: Colors.white, // إلغاء أي تأثير Material3
      margin: const EdgeInsets.only(bottom: 16.0),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- الصف العلوي: اسم الخدمة وأزرار الإجراءات ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    service.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF333333),
                    ),
                  ),
                ),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit_outlined, color: Colors.blueAccent),
                      onPressed: onEdit,
                      tooltip: 'تعديل الخدمة',
                      constraints: const BoxConstraints(), // إزالة المساحة الزائدة حول الأيقونة
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                      onPressed: () => _confirmDelete(context),
                      tooltip: 'حذف الخدمة',
                      constraints: const BoxConstraints(),
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Divider(),
            const SizedBox(height: 8),

            // --- وصف الخدمة ---
            Text(
              service.description?.isNotEmpty == true
                  ? service.description!
                  : 'لا يوجد وصف متاح لهذه الخدمة.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[700],
                height: 1.5,
              ),
            ),
            const SizedBox(height: 16),

            // --- معلومات التاريخ ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildDateInfo(
                  icon: Icons.calendar_today_outlined,
                  label: 'تم الإنشاء:',
                  date: service.createdAt,
                ),
                _buildDateInfo(
                  icon: Icons.sync_outlined,
                  label: 'آخر تحديث:',
                  date: service.updatedAt,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // --- ويدجت مساعدة لعرض معلومات التاريخ ---
  Widget _buildDateInfo({
    required IconData icon,
    required String label,
    required DateTime date,
  }) {
    return Row(
      children: [
        Icon(icon, size: 14, color: Colors.grey[600]),
        const SizedBox(width: 4),
        Text(
          '$label ${_formatDate(date)}',
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  // --- دالة لتنسيق التاريخ ---
  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  // --- دالة لتأكيد الحذف ---
  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('تأكيد الحذف'),
          content: const Text('هل أنت متأكد أنك تريد حذف هذه الخدمة؟ لا يمكن التراجع عن هذا الإجراء.'),
          actions: <Widget>[
            TextButton(
              child: const Text('إلغاء'),
              onPressed: () => Navigator.of(dialogContext).pop(),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                onDelete();
                Navigator.of(dialogContext).pop();
              },
              child: const Text('حذف'),
            ),
          ],
        );
      },
    );
  }
}