import 'package:flutter/material.dart';
import '../../domain/entities/ServiceEntity.dart';
import 'package:intl/intl.dart'; // ✅ إضافة مكتبة intl لتنسيق أفضل للتاريخ

class ServicesList extends StatelessWidget {
  final List<ServiceEntity> services;
  final void Function(int id) onDelete;
  final void Function(ServiceEntity service) onEdit;

  const ServicesList({
    required this.services,
    required this.onDelete,
    required this.onEdit,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    // ✅ التحقق من وجود بيانات لعرضها أولاً
    if (services.isEmpty) {
      return const Center(
        child: Text(
          "لا توجد خدمات لعرضها.",
          style: TextStyle(fontSize: 18, color: Colors.grey),
        ),
      );
    }

    // ✅ استخدام ListView.builder لعرض قائمة من البطاقات
    // هذا أفضل من ناحية الأداء ويعطينا التصميم المطلوب
    return ListView.builder(
      padding: const EdgeInsets.all(8.0), // إضافة هوامش حول القائمة
      itemCount: services.length,
      itemBuilder: (context, index) {
        final service = services[index];
        return Card(
          elevation: 4,
          margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- السطر الأول: اسم الخدمة وأزرار الإجراءات ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // استخدام Flexible لضمان أن النص لا يتجاوز الحدود
                    Flexible(
                      child: Text(
                        service.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    // أزرار التعديل والحذف
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          tooltip: 'تعديل',
                          icon: const Icon(Icons.edit, color: Colors.blue, size: 22),
                          onPressed: () => onEdit(service),
                        ),
                        IconButton(
                          tooltip: 'حذف',
                          icon: const Icon(Icons.delete, color: Colors.red, size: 22),
                          onPressed: () => _confirmDelete(context, service.id),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                // --- السطر الثاني: الوصف ---
                if (service.description != null && service.description!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: Text(
                      service.description!,
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontSize: 14,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),

                const Divider(), // فاصل مرئي
                const SizedBox(height: 8),

                // --- السطر الثالث: تواريخ الإنشاء والتحديث ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildDateInfo(
                      icon: Icons.calendar_today_outlined,
                      label: "تم الإنشاء:",
                      date: service.createdAt,
                    ),
                    _buildDateInfo(
                      icon: Icons.update_outlined,
                      label: "آخر تحديث:",
                      date: service.updatedAt,
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ✅ ويدجت مساعد لعرض التاريخ مع أيقونة وعنوان
  Widget _buildDateInfo({required IconData icon, required String label, required DateTime date}) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey.shade600),
        const SizedBox(width: 4),
        Text(
          '$label ${_formatDate(date)}',
          style: TextStyle(color: Colors.black54, fontSize: 12),
        ),
      ],
    );
  }

  String _formatDate(DateTime date) {
    // يمكنك تغيير التنسيق كما تشاء مثلاً: 'yyyy-MM-dd'
    return DateFormat('dd/MM/yyyy').format(date);
  }

  // ✅ دالة تأكيد الحذف (تبقى كما هي)
  void _confirmDelete(BuildContext context, int id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تأكيد الحذف'),
        content: const Text('هل أنت متأكد أنك تريد حذف هذه الخدمة؟'),
        actions: <Widget>[
          TextButton(
            child: const Text('إلغاء'),
            onPressed: () => Navigator.of(context).pop(),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('حذف', style: TextStyle(color: Colors.white)),
            onPressed: () {
              onDelete(id);
              Navigator.of(context).pop();
            },
          ),
        ],
      ),
    );
  }
}