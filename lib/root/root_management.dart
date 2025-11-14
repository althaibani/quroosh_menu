// private navigators
import 'package:quroosh_menu/view/screen/cart_screen/cart_screen.dart';
import 'package:quroosh_menu/view/screen/categories_screen/categories_screen.dart';
import 'package:quroosh_menu/view/screen/order_screen/order_screen.dart';
import 'package:quroosh_menu/view/screen/order_screen/widget/order_details.dart';
import 'package:quroosh_menu/view/screen/products_screen/product_details_screen.dart';
import 'package:quroosh_menu/view/screen/settings_screen/widget/printer_add_widget.dart';
import 'package:quroosh_menu/view/screen/table_screen/table_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';

import '../view/screen/home_screen/home_screen.dart';
import '../view/screen/login_screen/login_screen.dart';
import '../view/screen/menu_screen/menu_screen.dart';
import '../view/screen/print_screen/print_screen.dart';
import '../view/screen/print_screen/print_test_screen.dart';
import '../view/screen/products_screen/products_screen.dart';
import '../view/screen/settings_screen/setting_screen.dart';
import '../view/screen/settings_screen/widget/cashier_settings_widget.dart';
import '../view/screen/settings_screen/widget/table_setting_widget.dart';
import 'package:quroosh_menu/view/screen/order_confirmation_screen/order_confirmation_screen.dart';
import 'package:quroosh_menu/view/screen/payment_screen/card_payment_screen.dart';
import 'package:quroosh_menu/view/screen/payment_screen/payment_screen.dart';
import 'package/quroosh_menu/view/screen/order_type_screen/order_type_screen.dart';

import '../view/screen/splash_screen/splash_screen.dart';
import '../view/widget/dialog/bluetooth_printer_search2.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();
final categoriesKey = GlobalKey<NavigatorState>(debugLabel: 'categoriesKey');
final tableKey = GlobalKey<NavigatorState>(debugLabel: 'tableKey');
final orderKey = GlobalKey<NavigatorState>(debugLabel: 'orderKey');
final cartKey = GlobalKey<NavigatorState>(debugLabel: 'cartKey');

final goRouter = GoRouter(
  initialLocation: '/SplashScreen',
  navigatorKey: rootNavigatorKey,
  debugLogDiagnostics: true,
  routes: [
    GoRoute(
      path: '/PaymentScreen',
      pageBuilder: (context, state) => const NoTransitionPage(
        child: PaymentScreen(),
      ),
    ),
    GoRoute(
      path: '/CardPaymentScreen',
      pageBuilder: (context, state) => const NoTransitionPage(
        child: CardPaymentScreen(),
      ),
    ),
    GoRoute(
      path: '/OrderConfirmationScreen',
      pageBuilder: (context, state) => const NoTransitionPage(
        child: OrderConfirmationScreen(),
      ),
    ),
    GoRoute(
      path: '/SplashScreen',
      pageBuilder: (context, state) => const NoTransitionPage(
        child: SplashScreen(),
      ),
    ),
    GoRoute(
      path: '/LoginScreen',
      pageBuilder: (context, state) => const NoTransitionPage(
        child: LoginScreen(),
      ),
    ),
    GoRoute(
      path: '/OrderTypeScreen',
      pageBuilder: (context, state) => const NoTransitionPage(
        child: OrderTypeScreen(),
      ),
    ),
    GoRoute(
      path: '/MenuScreen',
      pageBuilder: (context, state) => const NoTransitionPage(
        child: MenuScreen(),
      ),
      routes: [
        StatefulShellRoute.indexedStack(
          builder: (context, state, navigationShell) {
            return HomeScreen(navigationShell: navigationShell);
          },
          branches: [
            StatefulShellBranch(
              navigatorKey: categoriesKey,
              routes: [
                GoRoute(
                  path: 'CategoriesScreen',
                  pageBuilder: (context, state) => const NoTransitionPage(
                    child: CategoriesScreen(),
                  ),
                  routes: [
                    GoRoute(
                      path: 'ProductsScreen',
                      builder: (context, state) => const ProductsScreen(),
                      routes: [
                        GoRoute(
                          path: 'ProductDetailsScreen',
                          builder: (context, state) => const ProductDetailsScreen(),
                        ),
                      ],
                    ),
                    GoRoute(
                      path: 'ProductDetailsScreen',
                      builder: (context, state) => const ProductDetailsScreen(),
                    ),
                  ],
                ),
              ],
            ),
            StatefulShellBranch(
              navigatorKey: cartKey,
              routes: [
                GoRoute(
                  path: 'CartScreen',
                  pageBuilder: (context, state) =>  NoTransitionPage(
                    child: CartScreen(),
                  ),
                ),
              ],
            ),
            StatefulShellBranch(
              navigatorKey: tableKey,
              routes: [
                GoRoute(
                  path: 'TableScreen',
                  pageBuilder: (context, state) {
                    Sample? sample = state.extra!=null?state.extra as Sample:null;
                    bool fromCart=sample!=null?sample.fromCart:false;
                    return NoTransitionPage(
                        child: TableScreen(fromCart: fromCart,));
                    },

                ),
              ],
            ),
            StatefulShellBranch(
              navigatorKey: orderKey,
              routes: [
                GoRoute(
                  path: 'OrderScreen',
                  pageBuilder: (context, state) => const NoTransitionPage(
                    child: OrderScreen(),
                  ),
                ),
              ],
            ),
          ],
        ),
        GoRoute(
            path: 'SettingScreen',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: SettingScreen(),
            ),
            routes: [
              GoRoute(
                path: 'CashierSettingsWidget',
                pageBuilder: (context, state) =>  NoTransitionPage(
                  child: CashierSettingsWidget(),
                ),
              ),
              GoRoute(
                path: 'TableSettingWidget',
                pageBuilder: (context, state) =>  NoTransitionPage(
                  child: TableSettingWidget(),
                ),
              ),
              GoRoute(
                path: 'PrinterScreen',
                pageBuilder: (context, state) =>  NoTransitionPage(
                  child: PrinterScreen(),
                ),
                routes: [
                  GoRoute(
                    path: 'PrintTestScreen',
                    pageBuilder: (context, state) =>  NoTransitionPage(
                      child: PrintTestScreen(),
                    ),
                  ),
                  GoRoute(
                    path: 'BluetoothPrinterSearch',
                    pageBuilder: (context, state) =>  NoTransitionPage(
                      child: BluetoothPrinterSearch(),
                    ),
                  ),
                ]
              ),
              GoRoute(
                path: 'PrintTestScreen',
                pageBuilder: (context, state) =>  NoTransitionPage(
                  child: PrintTestScreen(),
                ),
              ),
              GoRoute(
                path: 'BluetoothPrinterSearch',
                pageBuilder: (context, state) =>  NoTransitionPage(
                  child: BluetoothPrinterSearch(),
                ),
              ),
            ]
        ),
      ]
    ),
    GoRoute(
      path: '/PrintScreen',
      pageBuilder: (context, state) =>  NoTransitionPage(
        child: PrintScreen(),
      ),
    ),  ],
);
class Sample {
  bool fromCart;
  Sample({this.fromCart=false});}