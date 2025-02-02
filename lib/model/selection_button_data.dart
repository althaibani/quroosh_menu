import 'package:quroosh_menu/view/screen/menu_screen/menu_screen.dart';
import 'package:quroosh_menu/view/screen/order_screen/order_screen.dart';
import 'package:flutter/material.dart';

import '../view/screen/settings_screen/setting_screen.dart';
import '../view/screen/settings_screen/widget/cashier_settings_widget.dart';
import '../view/screen/settings_screen/widget/printer_add_widget.dart';
import '../view/screen/settings_screen/widget/table_setting_widget.dart';


final List<SelectionButtonData> dataMenu=[
  SelectionButtonData(label: "",labelEn: "", icon: Icons.home_sharp, type: 1,child: const MenuScreen(),),

  SelectionButtonData(label:"اعدادات" ,labelEn: "settings", icon: Icons.settings_suggest_outlined,type: 1,child: const SettingScreen(),),
];
final List<SelectionButtonData> dataMenuSetting=[
  SelectionButtonData(label: "اعدادات الكاشير",labelEn: "Cashier settings", icon: Icons.cast_sharp, type: 1,child:  CashierSettingsWidget(),),
  SelectionButtonData(label: "اعدادات الطاولات",labelEn: "Table settings", icon: Icons.table_bar_outlined, type: 1,child:  TableSettingWidget(),),
  SelectionButtonData(label: "اعدادات الطابعة", labelEn: "Printer Settings",icon: Icons.print_outlined,type: 1,child: const PrinterScreen(), ),
];

class SelectionButtonData {
  final IconData icon;
  final Widget child;
  final String label;
  final String labelEn;
  List<SelectionButtonData>? data2;
  final int? type;

  SelectionButtonData({
    required this.icon,
    required this.label,
    required this.type,
    required this.child,
    required this.labelEn,
    this.data2,
  });
}
