import 'package:flutter/material.dart';
import 'package:homeadmin/features/dashboard/presentation/widget/ChartContainer.dart';
import 'package:homeadmin/features/dashboard/presentation/widget/RecentActivityCard.dart';
import 'package:homeadmin/features/dashboard/presentation/widget/summary_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    bool isWideScreen = MediaQuery.of(context).size.width > 1100;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Dashboard Overview',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
                ),
              ],
            ),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.calendar_today_outlined, size: 16),
              label: const Text('Last 7 Days'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black54,
                elevation: 1,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            // Header

            const SizedBox(height: 24),

            // Summary Cards Grid
            GridView.count(
              crossAxisCount: isWideScreen ? 4 : 2, // قللنا عدد الأعمدة ليكبر حجم الكارت
              crossAxisSpacing: 24,
              mainAxisSpacing: 24,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: isWideScreen ? 1.3 : 1, // زودنا الارتفاع شوي
              children: const [
                SummaryCard(
                  title: 'Total Users',
                  value: '1250',
                  icon: Icons.supervised_user_circle_outlined,
                  iconColor: Colors.blue,
                ),
                SummaryCard(
                  title: 'Total Workers',
                  value: '89',
                  icon: Icons.engineering_outlined,
                  iconColor: Colors.orange,
                ),
                SummaryCard(
                  title: 'Services Booked',
                  value: '320',
                  icon: Icons.book_online_outlined,
                  iconColor: Colors.green,
                ),
                SummaryCard(
                  title: 'Active Services',
                  value: '3',
                  icon: Icons.design_services_outlined,
                  iconColor: Colors.red,
                ),
                SummaryCard(
                  title: 'Customers',
                  value: '156',
                  icon: Icons.star_border,
                  iconColor: Colors.purple,
                ),
              ],
            )
            ,

            const SizedBox(height: 24),

            // Charts and Activity (each section under the other)
            ServiceRequestTrendsChart(),
            const SizedBox(height: 16),

            WorkerPerformanceChart(),
            const SizedBox(height: 16),

            ServiceCategoriesChart(),
            const SizedBox(height: 16),

            RecentActivityCard(),
          ],
        ),
      ),
    );
  }
}
