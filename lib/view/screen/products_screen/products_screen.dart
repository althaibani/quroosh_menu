// Updated UI Only — Logic and Variables Preserved
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/view/screen/products_screen/widget/products_widget.dart';
import 'package:quroosh_menu/view/widget/shared_components/search_widget.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({Key? key}) : super(key: key);

  @override
  _ProductsScreenState createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  late ProductsController productsController;
  late AppDataController appDataController;

  @override
  void initState() {
    super.initState();
    productsController = Provider.of<ProductsController>(context, listen: false);
    appDataController = Provider.of<AppDataController>(context, listen: false);
  }

  @override
  Widget build(BuildContext context) {
    final categoryName = context.watch<ProductsController>().categories.name.toString();
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(categoryName),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            }
          },
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: SearchWidget(
              onChanged: (value) {
                productsController.productsFilter(value, appDataController);
              },
              controller: productsController.filterController,
              width: double.infinity,
            ),
          ),
          Expanded(
            child: ProductsWidget(allProducts: false),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                   context.go('/MenuScreen/CartScreen');
                },
                child: const Text('الدفع'),
              ),
            ),
            const SizedBox(width: 16),
             IconButton(
              onPressed: () {
                 context.go('/MenuScreen');
              },
              icon: const Icon(Icons.home, size: 32),
              style: IconButton.styleFrom(
                backgroundColor: theme.colorScheme.secondary,
                padding: const EdgeInsets.all(16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
