// Updated UI Only — Logic and Variables Preserved
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OrderTypeScreen extends StatelessWidget {
  const OrderTypeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('اختر نوع الطلب'),
        automaticallyImplyLeading: false, // No back button
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildOrderTypeButton(
              context: context,
              icon: Icons.restaurant_menu,
              title: 'داخل المطعم',
              subtitle: 'Dine-in',
              isSelected: true, // Example: make it dynamic later
              onTap: () {
                // TODO: Set order type
                context.go('/MenuScreen/CategoriesScreen');
              },
            ),
            const SizedBox(height: 24),
            _buildOrderTypeButton(
              context: context,
              icon: Icons.shopping_bag,
              title: 'سفري',
              subtitle: 'Takeaway',
              isSelected: false,
              onTap: () {
                // TODO: Set order type
                context.go('/MenuScreen/CategoriesScreen');
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: ElevatedButton(
                onPressed: () {
                   context.go('/MenuScreen/CategoriesScreen');
                },
                child: const Text('استمرار'),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              flex: 1,
              child: ElevatedButton.icon(
                 onPressed: () {
                   context.go('/MenuScreen');
                 },
                icon: const Icon(Icons.home),
                label: const Text(''),
                 style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.secondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderTypeButton({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(32.0),
        decoration: BoxDecoration(
          color: isSelected ? theme.primaryColor.withOpacity(0.1) : theme.colorScheme.secondary,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? theme.primaryColor : Colors.transparent,
            width: 2,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, size: 64, color: isSelected ? theme.primaryColor : theme.colorScheme.onSurface),
            const SizedBox(height: 16),
            Text(title, style: theme.textTheme.headlineMedium),
            Text(subtitle, style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
