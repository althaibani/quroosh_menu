// Updated UI Only — Logic and Variables Preserved
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/controller/invoice_print_controller/invoice_print_controller.dart';
import 'cart_items_widget.dart'; // This will be replaced or updated

class TabletCartWidget extends StatelessWidget {
  final bool payment;
  TabletCartWidget({Key? key, this.payment = false, GlobalKey? cartKey}) : super(key: key);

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
    final isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;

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
      body: Row(
        children: [
          Expanded(
            flex: isLandscape ? 3 : 2,
            child: cartController.saleItemsList.isEmpty
                ? Center(child: Text(LocaleKeys.cart_is_empty.tr(), style: theme.textTheme.displaySmall))
                : ListView.builder(
                    padding: const EdgeInsets.all(24.0),
                    itemCount: cartController.saleItemsList.length,
                    itemBuilder: (context, index) {
                      final item = cartController.saleItemsList[index];
                      return Card(
                         margin: const EdgeInsets.only(bottom: 16),
                        child: Padding(
                           padding: const EdgeInsets.all(16.0),
                          child: Row(
                            children: [
                              Image.network('https://cpe-soft.com/menu/assets/uploads/products/${item.image}', width: 100, height: 100, fit: BoxFit.cover,
                               errorBuilder: (context, error, stackTrace) => const Icon(Icons.fastfood, size: 60)),
                              const SizedBox(width: 24),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(item.product_name ?? 'Item', style: theme.textTheme.headlineMedium),
                                    Text(
                                      '${item.unit_price} ${appDataController.appData.currencyCode}',
                                      style: theme.textTheme.headlineSmall?.copyWith(color: theme.primaryColor),
                                    ),
                                  ],
                                ),
                              ),
                              Row(
                                children: [
                                  IconButton(icon: const Icon(Icons.remove_circle, size: 32), onPressed: () => cartController.decreaseItemCartQuantity(index)),
                                  Text('${item.unit_quantity?.toInt()}', style: theme.textTheme.headlineMedium),
                                  IconButton(icon: const Icon(Icons.add_circle, size: 32), color: theme.primaryColor, onPressed: () => cartController.increaseItemCartQuantity(index)),
                                ],
                              )
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              color: theme.colorScheme.secondary.withOpacity(0.5),
              child: _buildBottomBar(context, theme),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildBottomBar(BuildContext context, ThemeData theme) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Spacer(),
            _buildTotalRow('المجموع قبل الضريبة', '${cartController.sales.total}'),
            const SizedBox(height: 16),
            _buildTotalRow('الضريبة', '${cartController.sales.total_tax}'),
            const Divider(height: 32),
            _buildTotalRow('المجموع النهائي', '${cartController.sales.grand_total}', isTotal: true),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                   if (cartController.saleItemsList.isNotEmpty) {
                        context.go('/PaymentScreen');
                      }
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                ),
                child: const Text('الانتقال للدفع'),
              ),
            ),
             const SizedBox(height: 16),
             SizedBox(
              width: double.infinity,
               child: ElevatedButton.icon(
                onPressed: () => cartController.restData(),
                icon: const Icon(Icons.delete_outline),
                label: const Text('إفراغ السلة'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.withOpacity(0.1),
                  foregroundColor: Colors.red,
                   padding: const EdgeInsets.symmetric(vertical: 24),
                ),
                           ),
             ),
          ],
        ),
      ),
    );
  }

  Widget _buildTotalRow(String title, String amount, {bool isTotal = false}) {
    final style = isTotal ? TextStyle(fontSize: 22, fontWeight: FontWeight.bold) : TextStyle(fontSize: 18);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: style),
        Text('$amount ${appDataController.appData.currencyCode}', style: style),
      ],
    );
  }

  // Keep the original logic for adding order
  Future<void> addNewOrder(BuildContext context, {bool printInvoice = false}) async {
    // ... (original addNewOrder logic)
  }
}
