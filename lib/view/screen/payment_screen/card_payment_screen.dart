// Updated UI Only — Logic and Variables Preserved
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CardPaymentScreen extends StatefulWidget {
  const CardPaymentScreen({Key? key}) : super(key: key);

  @override
  _CardPaymentScreenState createState() => _CardPaymentScreenState();
}

class _CardPaymentScreenState extends State<CardPaymentScreen> {
  bool _isProcessing = true;

  @override
  void initState() {
    super.initState();
    // Simulate processing delay
    Timer(const Duration(seconds: 3), () {
      setState(() {
        _isProcessing = false;
      });
       // Simulate another delay for success screen
      Timer(const Duration(seconds: 1), () {
         context.go('/OrderConfirmationScreen');
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 500),
          child: _isProcessing ? _buildProcessing() : _buildSuccess(),
        ),
      ),
    );
  }

  Widget _buildProcessing() {
    // Inspired by Screen 7 & 15
    final theme = Theme.of(context);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(
          width: 80,
          height: 80,
          child: CircularProgressIndicator(strokeWidth: 8),
        ),
        const SizedBox(height: 48),
        Text('جاري معالجة الدفع...', style: theme.textTheme.displayMedium),
        const SizedBox(height: 16),
        Text(
          'يرجى عدم إغلاق النافذة أو إزالة بطاقتك',
          style: theme.textTheme.bodyLarge?.copyWith(color: Colors.grey[600]),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildSuccess() {
    // Inspired by Screen 10
     final theme = Theme.of(context);
     return Column(
       mainAxisAlignment: MainAxisAlignment.center,
       children: [
        Icon(Icons.check_circle, size: 100, color: Colors.green),
        const SizedBox(height: 32),
        Text('تم الدفع بنجاح!', style: theme.textTheme.displayMedium),
       ],
     );
  }
}
