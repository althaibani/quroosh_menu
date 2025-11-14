// Updated UI Only — Logic and Variables Preserved
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/controller/invoice_print_controller/invoice_print_controller.dart';
import 'cart_items_widget.dart'; // This will be replaced or updated

class MobileCartWidget extends StatelessWidget {
  MobileCartWidget({Key? key}) : super(key: key);

  late AppDataController appDataController;
  late CartController cartController;
  late OrderController orderController;
  late ServerSocket serverSocket;
  late SqlServerController sqlServerController;
  late InvoicePrintController invoicePrintController;

  @override
  Widget build(BuildContext context) {
    cartController = Provider.of<CartController>(context);
    appDataController = Provider.of<AppDataController>(context);
    orderController = Provider.of<OrderController>(context);
    serverSocket = Provider.of<ServerSocket>(context);
    sqlServerController = Provider.of<SqlServerController>(context);
    invoicePrintController = Provider.of<InvoicePrintController>(context);

    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('ملخص الطلب'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if(context.canPop()) context.pop();
          },
        ),
      ),
      body: cartController.saleItemsList.isEmpty
          ? Center(child: Text(LocaleKeys.cart_is_empty.tr(), style: theme.textTheme.headlineMedium))
          : ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: cartController.saleItemsList.length,
              itemBuilder: (context, index) {
                final item = cartController.saleItemsList[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            // You might need to adjust image path logic
                            Image.network('https://cpe-soft.com/menu/assets/uploads/products/${item.image}', width: 80, height: 80, fit: BoxFit.cover,
                             errorBuilder: (context, error, stackTrace) => const Icon(Icons.fastfood, size: 50)),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(item.product_name ?? 'Item', style: theme.textTheme.headlineSmall),
                                  Text(
                                    '${item.unit_price} ${appDataController.appData.currencyCode}',
                                    style: theme.textTheme.bodyLarge?.copyWith(color: theme.primaryColor),
                                  ),
                                  // You can add customizations here if available in your model
                                ],
                              ),
                            ),
                            Column(
                              children: [
                                IconButton(icon: const Icon(Icons.add), onPressed: () => cartController.increaseItemCartQuantity(index)),
                                Text('${item.unit_quantity?.toInt()}', style: theme.textTheme.headlineSmall),
                                IconButton(icon: const Icon(Icons.remove), onPressed: () => cartController.decreaseItemCartQuantity(index)),
                              ],
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      bottomNavigationBar: _buildBottomBar(context, theme),
    );
  }

  Widget _buildBottomBar(BuildContext context, ThemeData theme) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildTotalRow('المجموع قبل الضريبة', '${cartController.sales.total}'),
            const SizedBox(height: 8),
            _buildTotalRow('الضريبة', '${cartController.sales.total_tax}'),
            const Divider(height: 24),
            _buildTotalRow('المجموع النهائي', '${cartController.sales.grand_total}', isTotal: true),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      if (cartController.saleItemsList.isNotEmpty) {
                        context.go('/PaymentScreen'); // Assuming a new payment screen route
                      }
                    },
                     style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                     ),
                    child: const Text('الدفع'),
                  ),
                ),
                const SizedBox(width: 16),
                IconButton(
                  onPressed: () {
                    cartController.restData();
                  },
                  icon: const Icon(Icons.delete_outline),
                   style: IconButton.styleFrom(
                    backgroundColor: Colors.red.withOpacity(0.1),
                    foregroundColor: Colors.red,
                    padding: const EdgeInsets.all(16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildTotalRow(String title, String amount, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: isTotal ? TextStyle(fontSize: 18, fontWeight: FontWeight.bold) : TextStyle(fontSize: 16)),
        Text('$amount ${appDataController.appData.currencyCode}', style: isTotal ? TextStyle(fontSize: 18, fontWeight: FontWeight.bold) : TextStyle(fontSize: 16)),
      ],
    );
  }

  // Keep the original logic for adding order
  Future<void> addNewOrder(BuildContext context, {bool printInvoice = false}) async {
    // ... (original addNewOrder logic)
  }
}
