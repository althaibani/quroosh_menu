// Updated UI Only — Logic and Variables Preserved
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import '../../../model/database/database_model/companies.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({Key? key}) : super(key: key);
  @override
  _CategoriesScreenState createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  late CustomerController customerController;
  late ProductsController productsController;
  late AppDataController appDataController;
  late CartController cartController;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      productsController = Provider.of<ProductsController>(context, listen: false);
      customerController = Provider.of<CustomerController>(context, listen: false);
      appDataController = Provider.of<AppDataController>(context, listen: false);
      cartController = Provider.of<CartController>(context, listen: false);

      productsController.restListProducts();
      productsController.restListPromo();
      productsController.fetchCategories(appDataController);
      customerController.getAllCustomer();
      cartController.setCustomer(Companies(), customerController: customerController, appDataController: appDataController);
    });
  }

  @override
  Widget build(BuildContext context) {
    productsController = Provider.of<ProductsController>(context);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('اختر طلبك'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            // Assuming OrderTypeScreen is the previous screen
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/OrderTypeScreen');
            }
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: productsController.categoriesList.isEmpty
            ? const Center(child: CircularProgressIndicator())
            : GridView.builder(
                itemCount: productsController.categoriesList.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // You can adjust this for responsiveness
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 0.9,
                ),
                itemBuilder: (context, index) {
                  final category = productsController.categoriesList[index];
                  return _buildCategoryCard(
                    context: context,
                    imageUrl: category.image.toString(),
                    name: category.name.toString(),
                    onTap: () async {
                      if (index == 0) {
                        await productsController.setDataCategories(category);
                        await productsController.getBestSeller(cartController);
                      } else {
                        productsController.setIndexColorsTab(1);
                        await productsController.setDataCategories(category);
                        productsController.fetchProductsData(
                            appDataController, productsController.offsetP, category.id);
                      }
                      context.go('/MenuScreen/CategoriesScreen/ProductsScreen');
                    },
                  );
                },
              ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  // Navigate to cart/payment screen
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

  Widget _buildCategoryCard({
    required BuildContext context,
    required String imageUrl,
    required String name,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Card(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: CachedNetworkImage(
                imageUrl: 'https://cpe-soft.com/menu/assets/uploads/categories/$imageUrl',
                fit: BoxFit.cover,
                placeholder: (context, url) => const Center(child: CircularProgressIndicator()),
                errorWidget: (context, url, error) => const Icon(Icons.image, size: 50, color: Colors.grey),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text(
                name,
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall?.copyWith(fontSize: 18),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
