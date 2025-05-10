import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animated_dialog_updated/flutter_animated_dialog.dart';
import 'package:provider/provider.dart';
import '../../../../responsive_layout.dart';
import '../../../model/database/database_model/drop_down_model.dart';

class DialogSyncDuration extends StatelessWidget {



  late CartController cartController;
  late AppDataController appDataController;
  late Size size;
  @override
  Widget build(BuildContext context) {
    size = MediaQuery.of(context).size;
    cartController=Provider.of(context);
    appDataController=Provider.of(context);
    return tabletBody(context);
  }

  Widget tabletBody(BuildContext context) {
    bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
    return SizedBox(
      height: size.height*0.45,
      width: isOrientation?size.width*0.45:size.width,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Expanded(flex: 1,
              child: Container(
                decoration: BoxDecoration(
                    color: AppColors.purpleColor,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(25),
                      topRight: Radius.circular(25),
                    )
                ),
                width: isOrientation?size.width*0.45:size.width,
                child: ARText(title:LocaleKeys.Choose_automatic_sync.tr(),
                  size: PSize.medium,
                  fontColor: AppColors.white,
                ),
              )),
          Expanded(flex: 3,
              child: Container(
                decoration: BoxDecoration(
                    color: AppColors.white,
                ),
                padding: EdgeInsets.symmetric(vertical: size.height*0.08),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(flex:4,child: Container(
                      margin: EdgeInsets.symmetric(horizontal: size.width * 0.025,vertical: 7),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25)
                      ),
                      child: DropdownSearch<DropDownModel2>(
                        items: appDataController.syncDurationList,
                        popupProps: PopupPropsMultiSelection.menu(
                          showSelectedItems: true,
                          constraints: BoxConstraints(maxHeight: 150),
                          itemBuilder: (BuildContext context,DropDownModel2 ca,bool isSelected){
                            return itemBuilderWidget(context,null, ca.name,null,isSelected);
                          },
                        ),
                        onChanged: (DropDownModel2? value){
                          appDataController.setSyncDuration(value!);
                        }, dropdownBuilder: (context, unitsSelection){
                        return  dropdownBuilderWidget(unitsSelection?.name??"",size);
                      },
                        compareFn: (item, sItem) => item.name == sItem.name,
                        selectedItem: appDataController.syncDurationValue,
                        itemAsString: (DropDownModel2 u) => "${u.name}",
                        filterFn: (DropDownModel2 item, String filter) =>
                            item.name.toLowerCase().contains(filter.toLowerCase()),
                        dropdownButtonProps: const DropdownButtonProps(
                            isVisible: true
                        ),
                        //dropdownDecoratorProps: myDropDownProps(LocaleKeys.customer.tr(),size),
                      ),)),
                    Expanded(flex:4,child: Container(
                      margin: EdgeInsets.symmetric(horizontal: size.width * 0.025,vertical: 7),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25)
                      ),
                      child: DropdownSearch<DropDownModel>(
                        items: appDataController.syncDurationNumList,
                        popupProps: PopupPropsMultiSelection.menu(
                          showSelectedItems: true,
                          constraints: BoxConstraints(maxHeight: 150),
                          itemBuilder: (BuildContext context,DropDownModel ca,bool isSelected){
                            return itemBuilderWidget(context,null, ca.name,null,isSelected);
                          },
                        ),
                        onChanged: (DropDownModel? value){
                          appDataController.setSyncDurationNum(value!);
                        }, dropdownBuilder: (context, unitsSelection){
                        return  dropdownBuilderWidget(unitsSelection?.name??"",size);
                      },
                        compareFn: (item, sItem) => item.name == sItem.name,
                        selectedItem: appDataController.syncDurationNum,
                        itemAsString: (DropDownModel u) => "${u.name}",
                        filterFn: (DropDownModel item, String filter) =>
                            item.name.toLowerCase().contains(filter.toLowerCase()),
                        dropdownButtonProps: const DropdownButtonProps(
                            isVisible: true
                        ),
                        //dropdownDecoratorProps: myDropDownProps(LocaleKeys.customer.tr(),size),
                      ),)),
                  ],
                ),
              )),
          Expanded(flex: 1,
              child: Container(
                decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(25),
                      bottomRight: Radius.circular(25),
                    )
                ),
                padding: EdgeInsets.symmetric(vertical: size.height*0.02),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    InkWell(
                      onTap: () async {
                        appDataController.addSyncDuration();
                        Navigator.pop(context);
                      },
                      child: Container(
                        color: AppColors.purpleColor,
                        width: isOrientation?size.width/5:size.width/2.2,
                        alignment: Alignment.center,
                        child: ARText(title:LocaleKeys.ok.tr(), size: PSize.medium,),
                      ),
                    ),
                    InkWell(
                      onTap: () async {
                        Navigator.pop(context);
                      },
                      child: Container(
                        width: isOrientation?size.width/5:size.width/2.2,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            border: Border.all(color: AppColors.purpleColor,width: 2)
                        ),
                        child: ARText(title:LocaleKeys.cancel.tr(), size: PSize.medium,fontColor: AppColors.purpleColor,),
                      ),
                    ),
                  ],
                ),
              )),

        ],
      ),
    ); }
}


dialogSyncDuration(BuildContext context) {
  bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
  return isOrientation?showAnimatedDialog(
    context: context,
    barrierDismissible: true,
    builder: (BuildContext context) {
      return Dialog(
          shape: const RoundedRectangleBorder(borderRadius:
          BorderRadius.all(Radius.circular(25.0))),
          child: DialogSyncDuration());},
    animationType: DialogTransitionType.slideFromBottom,
    curve: Curves.fastOutSlowIn,
    duration: Duration(milliseconds: 500),
  ):showModalBottomSheet(
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
              top: Radius.circular(100.0))),
      context: context,
      isScrollControlled: true,
      builder: (context) =>
          SingleChildScrollView(
            child: DialogSyncDuration(),
          )
  );
}