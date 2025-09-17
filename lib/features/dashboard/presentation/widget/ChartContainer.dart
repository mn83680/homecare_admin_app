import 'package:flutter/material.dart';

// A generic container for all charts to avoid repetition
class ChartContainer extends StatelessWidget {
  final String title;
  final Widget chart;
  final double height;

  const ChartContainer({
    super.key,
    required this.title,
    required this.chart,
    this.height = 300,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 3,
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: chart,
          ),
        ],
      ),
    );
  }
}

// Specific chart widgets
class ServiceRequestTrendsChart extends StatelessWidget {
  const ServiceRequestTrendsChart({super.key});

  @override
  Widget build(BuildContext context) {
    return ChartContainer(
      title: 'Service Request Trends',
      // Replace with your actual chart widget
      chart: Center(child: Image.network('https://i.imgur.com/gY8VpBq.png')),
    );
  }
}

class ServiceCategoriesChart extends StatelessWidget {
  const ServiceCategoriesChart({super.key});

  @override
  Widget build(BuildContext context) {
    return ChartContainer(
      title: 'Service Categories',
      // Replace with your actual chart widget
      chart: Center(child: Image.network('https://i.imgur.com/B14g3s3.png')),
    );
  }
}

class WorkerPerformanceChart extends StatelessWidget {
  const WorkerPerformanceChart({super.key});

  @override
  Widget build(BuildContext context) {
    return ChartContainer(
      title: 'Worker Performance',
      // Replace with your actual chart widget
      chart: Center(child: Image.network('https://i.imgur.com/jI9Jm2g.png')),
    );
  }
}