// Updated UI Only — Logic and Variables Preserved
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/model/database/database_model/products.dart';
import 'package:go_router/go_router.dart';

class ProductsWidget extends StatefulWidget {
  final bool allProducts;
  const ProductsWidget({Key? key, required this.allProducts}) : super(key: key);

  @override
  _ProductsWidgetState createState() => _ProductsWidgetState();
}

class _ProductsWidgetState extends State<ProductsWidget> {
  final ScrollController _productsScrollController = ScrollController();
  late ProductsController productsController;
  late AppDataController appDataController;

  @override
  void initState() {
    super.initState();
    productsController = Provider.of<ProductsController>(context, listen: false);
    appDataController = Provider.of<AppDataController>(context, listen: false);

    _productsScrollController.addListener(() {
      if (_productsScrollController.position.maxScrollExtent ==
          _productsScrollController.position.pixels) {
        if (productsController.productsList.length >= 10) { // Assuming pagination limit is 10
          productsController.fetchProductsData(
            appDataController,
            productsController.offsetP,
            productsController.categories.id,
            allProducts: widget.allProducts,
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    productsController = Provider.of<ProductsController>(context);

    return productsController.productsList.isNotEmpty
        ? GridView.builder(
            padding: const EdgeInsets.all(16.0),
            controller: _productsScrollController,
            itemCount: productsController.productsList.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, // Adjust for responsiveness
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.75,
            ),
            itemBuilder: (context, index) {
              final product = productsController.productsList[index];
              return _buildProductCard(context, product);
            },
          )
        : Center(
            child: Text(
              LocaleKeys.No_results_found.tr(),
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          );
  }

  Widget _buildProductCard(BuildContext context, Products product) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: () {
        productsController.setProducts(product);
        context.go('/MenuScreen/CategoriesScreen/ProductsScreen/ProductDetailsScreen');
      },
      borderRadius: BorderRadius.circular(12),
      child: Card(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: CachedNetworkImage(
                imageUrl: 'https://cpe-soft.com/menu/assets/uploads/products/${product.image}',
                fit: BoxFit.cover,
                placeholder: (context, url) => const Center(child: CircularProgressIndicator()),
                errorWidget: (context, url, error) => const Icon(Icons.image, size: 50, color: Colors.grey),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  Text(
                    product.name ?? 'No Name',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineSmall?.copyWith(fontSize: 16, fontWeight: FontWeight.bold),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${product.price ?? 0.0} ${appDataController.appData.currencyCode}',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: theme.primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
