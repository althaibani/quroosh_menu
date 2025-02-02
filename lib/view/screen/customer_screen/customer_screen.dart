import 'package:quroosh_menu/view/screen/customer_screen/widget/customer_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';

class CustomerScreen extends StatefulWidget {
  final bool showAppBar;
  const CustomerScreen({Key? key,required this.showAppBar}) : super(key: key);
  @override
  customerScreen createState() => customerScreen();
}

class customerScreen extends State<CustomerScreen> {

  late CustomerController customerController;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      customerController = Provider.of(context,listen: false);
      customerController.setCustomerWidget(CustomerListScreen(showAppBar: widget.showAppBar,));
      customerController.getAllCustomer();
    });
  }

  @override
  Widget build(BuildContext context) {
    customerController = Provider.of(context);
    return widget.showAppBar?mobileBody():tabletBody();
  }
  mobileBody(){
    return Scaffold(
      appBar: customAooBare(context:context,title:LocaleKeys.customer.tr(),onTap:(){
        context.go("/MenuScreen");
      }),
      body: SingleChildScrollView(child: Column(
    children: [tabletBody()])),
    );
  }
  tabletBody(){
    return customerController.child;
  }

}
