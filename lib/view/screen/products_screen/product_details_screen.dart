// Updated UI Only — Logic and Variables Preserved
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:go_router/go_router.dart';

// --- Helper Models ---
enum Amount { none, less, normal, more }

class Ingredient {
  final String name;
  final String imageUrl;
  Amount amount;
  Ingredient({required this.name, required this.imageUrl, this.amount = Amount.normal});
}

class Addon {
  final String name;
  final String imageUrl;
  final double price;
  int quantity;
  Addon({required this.name, required this.imageUrl, required this.price, this.quantity = 0});
}

class SideOrder {
  final String name;
  final String imageUrl;
  final double price;
  SideOrder({required this.name, required this.imageUrl, required this.price});
}

class Drink {
  final String name;
  final String imageUrl;
  Drink({required this.name, required this.imageUrl});
}
// --------------------


class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({Key? key}) : super(key: key);

  @override
  _ProductDetailsScreenState createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  late CartController cartController;
  late ProductsController productsController;
  late AppDataController appDataController;

  // --- State for Customization ---
  final List<Ingredient> _ingredients = [
    Ingredient(name: 'طماطم', imageUrl: 'assets/images/tomatoes.png'),
    Ingredient(name: 'خس', imageUrl: 'assets/images/lettuce.png'),
    Ingredient(name: 'مخلل', imageUrl: 'assets/images/pickles.png'),
    Ingredient(name: 'بصل', imageUrl: 'assets/images/onions.png'),
  ];
  final List<Addon> _addons = [
    Addon(name: 'جبنة إضافية', imageUrl: 'assets/images/extra_cheese.png', price: 2.0),
    Addon(name: 'بيكون', imageUrl: 'assets/images/bacon.png', price: 3.5),
    Addon(name: 'هلابينو', imageUrl: 'assets/images/jalapeno.png', price: 1.5),
  ];
    final List<SideOrder> _sideOrders = [
    SideOrder(name: 'بطاطس', imageUrl: 'assets/images/fries.png', price: 5.0),
    SideOrder(name: 'حلقات بصل', imageUrl: 'assets/images/onion_rings.png', price: 7.0),
  ];
  final List<Drink> _drinks = [
    Drink(name: 'كوكا كولا', imageUrl: 'assets/images/coca_cola.png'),
    Drink(name: 'سبرايت', imageUrl: 'assets/images/sprite.png'),
    Drink(name: 'فانتا', imageUrl: 'assets/images/fanta.png'),
    Drink(name: 'ماء', imageUrl: 'assets/images/water.png'),
  ];
  SideOrder? _selectedSideOrder;
  Drink? _selectedDrink;
  int _quantity = 1;
  // -----------------------------


  @override
  void initState() {
    super.initState();
    cartController = Provider.of<CartController>(context, listen: false);
    productsController = Provider.of<ProductsController>(context, listen: false);
    appDataController = Provider.of<AppDataController>(context, listen: false);
    _selectedSideOrder = _sideOrders.first;
    _selectedDrink = _drinks.first;
  }

  void _nextPage() {
    if (_currentPage < 5) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    } else {
        // Here you would update the actual cart controller
        cartController.saleItem.unit_quantity = _quantity.toDouble();
        // ... add other customizations
        cartController.addItemCart(appDataController);
        context.go('/MenuScreen/CartScreen');
        ToastWidget.getToastModel(LocaleKeys.added.tr(), context);
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    } else {
      context.pop();
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _currentPage = index;
          });
        },
        physics: const NeverScrollableScrollPhysics(), // Disable swipe
        children: [
          _buildProductDetailsPage(), // Screen 3
          _buildIngredientsPage(),     // Screen 11
          _buildAddonsPage(),          // Screen 14
          _buildSideOrderPage(),       // Screen 9
          _buildDrinksPage(),          // Screen 4
          _buildSummaryPage(),         // Screen 8
        ],
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildProductDetailsPage() {
     // ... (code from previous step)
        final product = context.watch<ProductsController>().products;
    final theme = Theme.of(context);
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 350.0,
            pinned: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => context.pop(),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: CachedNetworkImage(
                imageUrl: 'https://cpe-soft.com/menu/assets/uploads/products/${product.image}',
                fit: BoxFit.cover,
                errorWidget: (context, url, error) => Container(color: Colors.grey),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    product.name ?? 'Classic Burger',
                    style: theme.textTheme.displayMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    product.product_details ?? 'A delicious classic burger with fresh lettuce, tomato, and cheese.',
                    style: theme.textTheme.bodyLarge?.copyWith(color: Colors.grey[600]),
                    textAlign: TextAlign.center,
                  ),
                   const SizedBox(height: 24),
                  Text(
                    '${product.price ?? 0.0} ${appDataController.appData.currencyCode}',
                    style: theme.textTheme.displaySmall?.copyWith(color: theme.primaryColor, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIngredientsPage() {
    // ... (code from previous step)
        final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text("اختر مكوناتك"), centerTitle: true, automaticallyImplyLeading: false),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: _ingredients.length,
        itemBuilder: (context, index) {
          final ingredient = _ingredients[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      Image.asset(ingredient.imageUrl, width: 60, height: 60),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(ingredient.name, style: theme.textTheme.headlineSmall),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SegmentedButton<Amount>(
                    segments: const [
                      ButtonSegment(value: Amount.none, label: Text('بدون')),
                      ButtonSegment(value: Amount.less, label: Text('قليل')),
                      ButtonSegment(value: Amount.normal, label: Text('عادي')),
                      ButtonSegment(value: Amount.more, label: Text('زيادة')),
                    ],
                    selected: {ingredient.amount},
                    onSelectionChanged: (Set<Amount> newSelection) {
                      setState(() {
                        ingredient.amount = newSelection.first;
                      });
                    },
                     style: SegmentedButton.styleFrom(
                      backgroundColor: theme.colorScheme.secondary,
                      foregroundColor: theme.colorScheme.onSurface,
                      selectedBackgroundColor: theme.primaryColor,
                      selectedForegroundColor: theme.colorScheme.onPrimary,
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildAddonsPage() {
    // ... (code from previous step)
        final theme = Theme.of(context);
     return Scaffold(
      appBar: AppBar(title: const Text("على مزاجك"), centerTitle: true, automaticallyImplyLeading: false),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: _addons.length,
        itemBuilder: (context, index) {
          final addon = _addons[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Image.asset(addon.imageUrl, width: 70, height: 70),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(addon.name, style: theme.textTheme.headlineSmall),
                        Text('${addon.price} ${appDataController.appData.currencyCode}', style: theme.textTheme.bodyLarge?.copyWith(color: Colors.grey[600])),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove_circle),
                        onPressed: () {
                          setState(() {
                            if (addon.quantity > 0) addon.quantity--;
                          });
                        },
                      ),
                      Text('${addon.quantity}', style: theme.textTheme.headlineSmall),
                      IconButton(
                        icon: const Icon(Icons.add_circle),
                        color: theme.primaryColor,
                        onPressed: () {
                          setState(() {
                            addon.quantity++;
                          });
                        },
                      ),
                    ],
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSideOrderPage() {
    // ... (code from previous step)
        final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text("اختر الطلب الجانبي"), centerTitle: true, automaticallyImplyLeading: false),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: _sideOrders.length,
        itemBuilder: (context, index) {
          final sideOrder = _sideOrders[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(
                color: _selectedSideOrder == sideOrder ? theme.primaryColor : Colors.transparent,
                width: 2,
              ),
            ),
            child: RadioListTile<SideOrder>(
              title: Text(sideOrder.name, style: theme.textTheme.headlineSmall),
              subtitle: Text('${sideOrder.price} ${appDataController.appData.currencyCode}', style: theme.textTheme.bodyLarge),
              value: sideOrder,
              groupValue: _selectedSideOrder,
              onChanged: (SideOrder? value) {
                setState(() {
                  _selectedSideOrder = value;
                });
              },
              secondary: Image.asset(sideOrder.imageUrl, width: 70, height: 70),
              activeColor: theme.primaryColor,
              contentPadding: const EdgeInsets.all(16),
            ),
          );
        },
      ),
    );
  }


  Widget _buildDrinksPage() {
    // ... (code from previous step)
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text("اختارك من المشروبات"), centerTitle: true, automaticallyImplyLeading: false),
      body: GridView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: _drinks.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 0.8,
        ),
        itemBuilder: (context, index) {
          final drink = _drinks[index];
          final isSelected = _selectedDrink == drink;
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedDrink = drink;
              });
            },
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(
                  color: isSelected ? theme.primaryColor : Colors.transparent,
                  width: 2,
                ),
              ),
              child: Stack(
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Image.asset(drink.imageUrl),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(drink.name, style: theme.textTheme.headlineSmall),
                      ),
                    ],
                  ),
                  if (isSelected)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Icon(Icons.check_circle, color: theme.primaryColor),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSummaryPage() {
    final theme = Theme.of(context);
    final product = context.watch<ProductsController>().products;
    final addonsTotal = _addons.fold(0.0, (sum, item) => sum + (item.quantity * item.price));
    final sideOrderPrice = _selectedSideOrder?.price ?? 0.0;
    final subtotal = (product.price ?? 0.0) + addonsTotal + sideOrderPrice;

    return Scaffold(
      appBar: AppBar(title: const Text("ملخص الطلب"), centerTitle: true, automaticallyImplyLeading: false),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(product.name ?? '', style: theme.textTheme.displaySmall),
                      Text('${product.price} ${appDataController.appData.currencyCode}', style: theme.textTheme.headlineSmall?.copyWith(color: theme.primaryColor)),
                      const Divider(height: 32),
                      // ... List selected addons, ingredients, side, drink
                       Text('الإضافات:', style: theme.textTheme.headlineSmall),
                       ..._addons.where((a) => a.quantity > 0).map((a) => Text('+ ${a.name} (x${a.quantity})')),
                       const SizedBox(height: 16),
                       Text('الطلب الجانبي:', style: theme.textTheme.headlineSmall),
                       Text(_selectedSideOrder?.name ?? 'لا يوجد'),
                        const SizedBox(height: 16),
                       Text('المشروب:', style: theme.textTheme.headlineSmall),
                       Text(_selectedDrink?.name ?? 'لا يوجد'),
                      const Divider(height: 32),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('المجموع الفرعي', style: theme.textTheme.headlineSmall),
                          Text('$subtotal ${appDataController.appData.currencyCode}', style: theme.textTheme.headlineSmall?.copyWith(color: theme.primaryColor, fontWeight: FontWeight.bold)),
                        ],
                      )
                    ],
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Column(
                    children: [
                       IconButton(
                        icon: const Icon(Icons.add_circle, size: 48),
                        color: theme.primaryColor,
                        onPressed: () => setState(() => _quantity++),
                      ),
                      Text('$_quantity', style: theme.textTheme.displayMedium),
                       IconButton(
                        icon: const Icon(Icons.remove_circle, size: 48),
                         onPressed: () => setState(() { if(_quantity > 1) _quantity--; }),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavBar() {
    // ... (code from previous step)
         final theme = Theme.of(context);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Row(
          children: [
             IconButton(
              onPressed: () => context.go('/MenuScreen'),
              icon: const Icon(Icons.home),
              style: IconButton.styleFrom(
                backgroundColor: theme.colorScheme.secondary,
                padding: const EdgeInsets.all(16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(width: 16),
            ElevatedButton(
              onPressed: _previousPage,
               style: ElevatedButton.styleFrom(
                backgroundColor: theme.colorScheme.secondary,
                foregroundColor: theme.colorScheme.onSurface,
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('عودة'),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton(
                onPressed: _nextPage,
                 style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(_currentPage == 5 ? 'تأكيد وإضافة للسلة' : 'استمرار'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
