// Updated UI Only — Logic and Variables Preserved
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('المجموع النهائي: ١٢٥ ريال'), // Placeholder
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text('كيف تحب أن تدفع؟', style: theme.textTheme.displayMedium, textAlign: TextAlign.center),
            const SizedBox(height: 48),
            _buildPaymentOption(
              context: context,
              icon: Icons.payments,
              title: 'دفع نقدي',
              subtitle: 'ادفع عند الكاشير',
              buttonText: 'تأكيد الدفع النقدي',
              onTap: () {
                // Logic for cash payment, then navigate
                context.go('/OrderConfirmationScreen');
              },
            ),
            const SizedBox(height: 24),
            _buildPaymentOption(
              context: context,
              icon: Icons.credit_card,
              title: 'دفع إلكتروني',
              subtitle: 'بطاقة / Apple Pay / Google Pay',
              buttonText: 'تأكيد الدفع الإلكتروني',
              onTap: () {
                // Navigate to the card processing screen
                context.go('/CardPaymentScreen');
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentOption({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required String buttonText,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Icon(icon, size: 64, color: theme.primaryColor),
            const SizedBox(height: 16),
            Text(title, style: theme.textTheme.headlineMedium),
            Text(subtitle, style: theme.textTheme.bodyLarge?.copyWith(color: Colors.grey[600])),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onTap,
                child: Text(buttonText),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
