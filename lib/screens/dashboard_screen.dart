import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: Colors.green,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pop(context);
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Top Cards
            GridView.count(
              shrinkWrap: true,
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.3,
              children: [
                dashboardCard(
                  title: 'Today Sales',
                  value: '₹ 0',
                  icon: Icons.currency_rupee,
                  color: Colors.green,
                ),
                dashboardCard(
                  title: 'Total Products',
                  value: '0',
                  icon: Icons.inventory,
                  color: Colors.blue,
                ),
                dashboardCard(
                  title: 'Low Stock',
                  value: '0',
                  icon: Icons.warning,
                  color: Colors.orange,
                ),
                dashboardCard(
                  title: 'Expiry Alerts',
                  value: '0',
                  icon: Icons.event_busy,
                  color: Colors.red,
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Buttons
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.4,
                children: [
                  menuButton('Masters', Icons.settings),
                  menuButton('Purchase', Icons.shopping_cart),
                  menuButton('Billing', Icons.receipt_long),
                  menuButton('Reports', Icons.bar_chart),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Dashboard Card Widget
  Widget dashboardCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 30, color: color),
            const Spacer(),
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              title,
              style: const TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  // Menu Button Widget
  Widget menuButton(String title, IconData icon) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.green.shade600,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      onPressed: () {},
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 32, color: Colors.white),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
