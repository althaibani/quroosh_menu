// Updated UI Only — Logic and Variables Preserved
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OrderConfirmationScreen extends StatelessWidget {
  const OrderConfirmationScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // You would get the real order number from your controller
    const orderNumber = "152";

    return Scaffold(
      appBar: AppBar(
        title: const Text('الاتجاهات'),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Spacer(),
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 32.0),
                child: Column(
                  children: [
                    Text('رقم طلبك', style: theme.textTheme.headlineMedium),
                    Text(orderNumber, style: theme.textTheme.displayLarge?.copyWith(color: theme.primaryColor, fontWeight: FontWeight.bold, fontSize: 80)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            _buildInstructionStep(context, icon: Icons.storefront, text: 'انتقل إلى الكاشير', step: '1'),
            _buildInstructionStep(context, icon: Icons.credit_card, text: 'سدد قيمة الطلب', step: '2'),
            _buildInstructionStep(context, icon: Icons.cooking, text: 'سيتم البدء في الإعداد', step: '3'),
            const Spacer(),
             Text('استمتع!', style: theme.textTheme.displayMedium?.copyWith(color: theme.primaryColor), textAlign: TextAlign.center),
            const Spacer(),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(context),
    );
  }

  Widget _buildInstructionStep(BuildContext context, {required IconData icon, required String text, required String step}) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Icon(icon, size: 40, color: theme.primaryColor),
            const SizedBox(width: 24),
            Expanded(child: Text(text, style: theme.textTheme.headlineSmall)),
            Text(step, style: theme.textTheme.headlineMedium?.copyWith(color: theme.primaryColor)),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavBar(BuildContext context){
    final theme = Theme.of(context);
    return SafeArea(
      child: Padding(
         padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
             ElevatedButton(
              onPressed: () => context.go('/MenuScreen'), // Go back to categories or menu
               style: ElevatedButton.styleFrom(
                backgroundColor: theme.colorScheme.secondary,
                foregroundColor: theme.colorScheme.onSurface,
              ),
              child: const Icon(Icons.arrow_forward),
            ),
             ElevatedButton(
              onPressed: () => context.go('/'), // Go to splash/home
              child: const Icon(Icons.home),
            ),
          ],
        ),
      ),
    );
  }
}
