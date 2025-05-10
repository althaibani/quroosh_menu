import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animated_dialog_updated/flutter_animated_dialog.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:provider/provider.dart';
import 'package:searchfield/searchfield.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'my_progress.dart';



class SynchronizationDialog extends StatefulWidget {
  _SynchronizationDialog  createState() => _SynchronizationDialog();
}

class _SynchronizationDialog  extends State<SynchronizationDialog> {
  final apiKey = TextEditingController();
  final warehouseCode = TextEditingController();
  final focusNode = FocusNode();
  final focus1 = FocusNode();
  final focus2 = FocusNode();
  List<String> apiKeyList =  [];
  List<String> warehouseCodeList =[];
  final _formKey1 = GlobalKey<FormState>();

  @override
  void dispose() {
    focus1.dispose();
    focus2.dispose();
    warehouseCode.dispose();
    apiKey.dispose();
    super.dispose();
  }
  @override
  void initState() {
    super.initState();
    getStringKey();
  }
  getStringKey()async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      apiKeyList = prefs.getStringList('tai_apiKeyList') ?? [];
      warehouseCodeList = prefs.getStringList('tai_warehouseCodeList') ?? [];
    });
  }

  late AppDataController appDataController;
  @override
  Widget build(BuildContext context) {
    //authController.text='wggko8so4gs0wks0g000s4kk00o0o0wgwco0sww4';
    //authController.text='4480gsgog4wksgkk0ssokkog800o40owkkwc0sgs';
    // authController.text='qr';
    // wareHouseController.text='w_1';
    Size size = MediaQuery.of(context).size;
    bool isorientation = MediaQuery.of(context).orientation == Orientation.landscape;
    final DatabaseSyncController databaseSyncModelDio = Provider.of(context);
     appDataController = Provider.of(context);
    return RawKeyboardListener(
      focusNode: focusNode,
      onKey: (event)async{
        if(event.isKeyPressed(LogicalKeyboardKey.enter)) {
          await onTapSyn(databaseSyncModelDio,context);
        }else if(event.isKeyPressed(LogicalKeyboardKey.tab)) {
          FocusScope.of(context).nextFocus();
        }
      },
      child:Container(
          color: Theme.of(context).cardColor,
          width: isorientation ? size.width * 0.5 : size.width * 0.9,
          height: isorientation ? size.height * 0.5 : size.height * 0.45,
          alignment: Alignment.center,
          child:Column(
            children: [
              Container(
                  height: size.height * 0.07,
                  width: isorientation ? size.width * 0.5 : size.width * 0.9,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: AppColors.purpleColor,
                      borderRadius: BorderRadius.circular(0)
                  ),
                  child: Row(
                    mainAxisAlignment:MainAxisAlignment.center,
                    children: [
                      InkWell(
                          onTap: ()  {
                            Navigator.pop(context);
                          },
                          child:Icon(Icons.cancel_outlined)),
                      SizedBox(
                        width: isorientation ? size.width * 0.5/1.1 : size.width * 0.9/1.3 ,
                        child: ARText(title: "المزامنة"  ,size: PSize.medium,fontColor: AppColors.white),
                      ),

                    ],
                  )
              ),
              Form(
                  key: _formKey1,

                  child:Column(
                    children: [
                      _buildTextField(isorientation, size, "api key",isorientation ? size.height * 0.25 : size.height * 0.2,focus1, apiKeyList, Icons.whatshot_outlined, apiKey),
                      _buildTextField(isorientation, size, "wareHouse code",isorientation ? size.height * 0.1 : size.height * 0.1,focus2, warehouseCodeList, Icons.sync, warehouseCode),
                    ],
                  )),
              Container(
                alignment: Alignment.center,
                padding: EdgeInsets.only(left: size
                    .width * 0.02, right: size
                    .width * 0.02),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () async {
                        await onTapSyn(databaseSyncModelDio,context);
                      },
                      child:
                      Container(
                          width: isorientation ? size
                              .width * 0.2 : size
                              .width * 0.35,
                          height: size
                              .height * 0.052,
                          alignment: Alignment.center,
                          decoration:BoxDecoration(
                              color: Theme.of(context).cardColor,
                              border: Border.all(color: AppColors.purpleColor),
                              borderRadius: BorderRadius.circular(10)
                          ),
                          child: ARText(title: "مزامنة"  ,size: PSize.small,fontColor: AppColors.purpleColor,) ),),
                    InkWell(onTap: () async{
                      await databaseSyncModelDio.deleteTables();
                      ToastWidget.getToastModel("تمت التهئة", context);
                    }, child: Container(
                        width: isorientation ? size
                            .width * 0.2 : size
                            .width * 0.35,
                        height: size
                            .height * 0.052,
                        alignment: Alignment.center,
                        decoration:BoxDecoration(
                            color: Theme.of(context).cardColor,
                            border: Border.all(color: AppColors.purpleColor),
                            borderRadius: BorderRadius.circular(10)
                        ),
                        child: ARText(title: "تهيئة" ,size: PSize.small,fontColor: AppColors.purpleColor,) ),),
                  ],),
              )
            ],
          ))
      ,);
  }
  Widget _buildTextField(isorientation,size,myText,height,focus,List<String> apiKeyList,myIcon,controller){
    return Container(
        width: isorientation ? size.width * 0.5 : size.width * 0.9,
        height: height,
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(horizontal:  size.width * 0.01),
        decoration:  BoxDecoration(
          color: Theme.of(context).cardColor,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ARText(title:  myText ,size: PSize.small,fontColor: AppColors.grey,),
            Container(
              alignment: Alignment.center,
              height: size.height * 0.5,
              width: isorientation ? size.width * 0.35 : size.width *
                  0.55,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(44),
              ),
              child: SearchField(
                focusNode: focus,
                marginColor:Colors.amber,
                onSearchTextChanged: (query) {
                  final filter = apiKeyList.where((element) => element.toLowerCase().contains(query.toLowerCase())).toList();
                  return filter.map((e) => SearchFieldListItem(e)).toList();
                },
                suggestions: apiKeyList
                    .map((country) => SearchFieldListItem(country))
                    .toList(),
                enabled: true,
                suggestionDirection: SuggestionDirection.down,
                suggestionStyle: Theme.of(context).textTheme.titleSmall,
                searchInputDecoration: SearchInputDecoration(
                    isDense: true,
                    border: const OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(
                      vertical: isorientation
                          ? size.height * 0.01
                          : size.height * 0.01,
                      horizontal: isorientation
                          ? size.width * 0.01
                          : size.width * 0.01,),
                    prefixIcon: IconButton(
                      alignment: Alignment.center,
                      onPressed: () {
                      },
                      icon: Icon(
                        myIcon,
                        size: isorientation
                            ? size.width * 0.015
                            : size.width * 0.05,
                      ),
                    ),
                    hintStyle: Theme.of(context).textTheme.titleSmall,
                    enabledBorder: OutlineInputBorder(
                      borderSide:  BorderSide(
                          width: 1,
                          color: AppColors.purpleColor
                      ),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide:  BorderSide(
                          width: 1,
                          color: AppColors.purpleColor
                      ),
                      borderRadius: BorderRadius.circular(50),
                    )
                ),

                suggestionAction: SuggestionAction.next,
                maxSuggestionsInViewPort:5,
                suggestionState: Suggestion.expand,
                suggestionItemDecoration:  BoxDecoration(
                    border: Border.all(color: AppColors.purpleColor,)
                ),

                controller: controller,
                itemHeight: 45,
                textInputAction:TextInputAction.unspecified,
                inputType: TextInputType.text,
                autofocus: true,
              ),
            ),

          ],));

  }
  onTapSyn(DatabaseSyncController databaseSyncController,context)async{
    try{
      if (warehouseCode.text.toString() !="" && apiKey.text.toString() !="") {
        Navigator.pop(context);
        showProgress(context);
        databaseSyncController.getDataAdvanceRequest(
            apiKey: apiKey.text.toString(),
            warehouseCode: warehouseCode.text.toString()
        ).then((value) async{
          if (value == 1) {
            await databaseSyncController.getAllProductsRequest();
            await databaseSyncController.getDataWarehousesProductsRequest();
            appDataController.setTimerSyncDuration(DateTime.now().toString());
          } else if (value == 2) {
            Navigator.pop(context);
            ToastWidget.getToastModel(LocaleKeys.invalid_api_key.tr(), context);
          } else if (value == 3) {
            Navigator.pop(context);
            ToastWidget.getToastModel(LocaleKeys.wifi_wrong.tr(), context);
          }
        });
      }else {
        ToastWidget.getToastModel(LocaleKeys.empty_fields.tr(), context);
      }}catch(e){
      print(e);
    }
  }

}

synchronizationDialog(BuildContext context) {
  return showAnimatedDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return Dialog(
          shape: const RoundedRectangleBorder(borderRadius:
          BorderRadius.all(Radius.circular(10.0))),
          child:SynchronizationDialog());
    },
    animationType: DialogTransitionType.slideFromBottom,
    curve: Curves.fastOutSlowIn,
    duration: const Duration(milliseconds: 500),
  );

}