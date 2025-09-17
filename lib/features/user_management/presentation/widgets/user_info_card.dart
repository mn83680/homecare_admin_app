// lib/features/user_management/presentation/widgets/user_info_card.dart

import 'package:flutter/material.dart';
import '../../domain/entities/user_entity.dart';
import '../../../../../core/colors.dart'; // تأكد من أن هذا المسار صحيح

class UserInfoCard extends StatelessWidget {
  final UserEntity user;
  final VoidCallback onDeactivate;

  const UserInfoCard({
    super.key,
    required this.user,
    required this.onDeactivate,
  });

  @override
  Widget build(BuildContext context) {
    // تحديد لون الحالة بناءً على حالة المستخدم
    final statusColor = user.active ? Colors.green : Colors.grey;
    final statusBackgroundColor = user.active ? Colors.green.withOpacity(0.1) : Colors.grey.withOpacity(0.1);
    final statusTextColor = user.active ? Colors.green[800] : Colors.grey[800];
    final statusText = user.active ? 'Active' : 'Inactive';

    return Card(
      elevation: 2,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- الصف العلوي: الاسم، الدور، وحالة النشاط ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${user.firstName} ${user.lastName}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF333333),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        user.role, // "Customer" or "Service Provider"
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                    color: statusBackgroundColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    statusText,
                    style: TextStyle(
                      color: statusTextColor,
                      fontWeight: FontWeight.w500,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // --- معلومات الاتصال ---
            _buildInfoRow(
              icon: Icons.email_outlined,
              text: user.email,
            ),
            const SizedBox(height: 12),
            _buildInfoRow(
              icon: Icons.phone_outlined,
              text: user.phone,
            ),
            const SizedBox(height: 12),
            // ملاحظة: حقل الدفع غير موجود في UserEntity، لذا نستخدم قيمة ثابتة
            _buildInfoRow(
              icon: Icons.payment_outlined,
              text: 'Payment: \$0.00',
            ),

            const Spacer(), // يدفع الزر إلى أسفل البطاقة

            // --- زر إلغاء التنشيط ---
            SizedBox(
              width: double.infinity,
              child: TextButton.icon(
                onPressed: onDeactivate,
                icon: const Icon(Icons.person_off_outlined, size: 18),
                label: const Text('Deactivate'),
                style: TextButton.styleFrom(
                  backgroundColor: const Color(0xFFFEF2F2), // أحمر فاتح
                  foregroundColor: const Color(0xFFDC2626), // أحمر غامق
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- ويدجت مساعدة لإنشاء صفوف المعلومات (أيقونة + نص) ---
  Widget _buildInfoRow({required IconData icon, required String text}) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey[500], size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[800],
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

}