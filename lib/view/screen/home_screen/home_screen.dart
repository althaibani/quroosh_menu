import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import '../../widget/shared_components/button_menu_wid.dart';




class HomeScreen extends StatefulWidget {
  const HomeScreen({
    Key? key,
    required this.navigationShell,
  });
  final StatefulNavigationShell navigationShell;
  @override
  homeScreen createState() => homeScreen();
}

class homeScreen extends State<HomeScreen> {

  @override
  void initState() {
    super.initState();
  }

  void _goBranch(int index) {
    widget.navigationShell.goBranch(
      index,
      initialLocation: index == widget.navigationShell.currentIndex,
    );
    if(index==2){
      print("$index index");
        ServerSocket serverSocket = Provider.of(context,listen: false);
        CartController cartController = Provider.of(context,listen: false);
        AppDataController appDataController=Provider.of(context,listen: false);
        cartController.getDept(appDataController,serverSocket);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteApp,
      body: widget.navigationShell,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: CustomBottomItem(
        onTap: _goBranch,
        currentIndex: widget.navigationShell.currentIndex,
      ),
    );
  }

}
