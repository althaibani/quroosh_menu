import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animated_dialog_updated/flutter_animated_dialog.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/view/widget/shared_components/search_widget.dart';

import '../../../../../responsive_layout.dart';
import '../../../../controller/printer_data_controller/printer_controller.dart';


class PrinterPreferencesProduct extends StatelessWidget {
  PrinterPreferencesProduct({Key? key});
  late Size size;
  late PrinterController printerController;
  late bool isOrientation;

  @override
  Widget build(BuildContext context) {
    size = MediaQuery.of(context).size;
    printerController = Provider.of(context);

    isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
    return bodyWidget(context);
  }

  Widget bodyWidget(BuildContext context) {
    return SizedBox(
      width: isOrientation ? size.width * 0.5 : size.width,
      height: isOrientation ? null: size.height*0.9,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
              flex: 1,
              child: Container(
                decoration: BoxDecoration(
                    color: AppColors.purpleColor,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(25),
                      topRight: Radius.circular(25),
                    )),
                width: double.infinity,
                child: ARText(
                  title: LocaleKeys.add_product.tr(),
                  size: PSize.medium,
                  fontColor: AppColors.white,
                ),
              )),
          Expanded(
              flex: 1,
              child: Container(
                color: AppColors.white,
                child: Row(
                  children: [
                    customButton(LocaleKeys.knowledge_products.tr(), 1, size,
                        () {
                      printerController.setType(1);
                    }, printerController.addProductsType),
                    customButton(
                        LocaleKeys.knowledge_not_products.tr(), 2, size, () {
                      printerController.setType(2);
                    }, printerController.addProductsType),
                  ],
                ),
              )),
          Expanded(
              flex: 7,
              child: printerController.addProductsType == 1
                  ? knowledgeProducts(context)
                  : knowledgeNotProducts(context)),
          Expanded(
              flex: 1,
              child: Container(
                color: AppColors.white,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    InkWell(
                      onTap: () async {
                        await printerController
                            .addPrintingStreamProductsToList();
                      },
                      child: Container(
                        width: isOrientation ? size.width / 7 : size.width / 3,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            border: Border.all(
                                color: AppColors.purpleColor, width: 2)),
                        margin: EdgeInsets.symmetric(vertical: 5),
                        child: ARText(
                          title: LocaleKeys.add.tr(),
                          size: PSize.medium,
                          fontColor: AppColors.purpleColor,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () async {
                        if (printerController.addProductsType == 1) {
                          await printerController
                              .printingStreamProductsAddedCancel();
                          printerController.restProductsAddedList();
                        } else {
                          await printerController
                              .printingStreamProductsCancel();
                        }
                      },
                      child: Container(
                        color: AppColors.purpleColor,
                        width: isOrientation ? size.width / 7 : size.width / 3,
                        alignment: Alignment.center,
                        margin: EdgeInsets.symmetric(vertical: 5),
                        child: ARText(
                          title: LocaleKeys.delete.tr(),
                          size: PSize.medium,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () async {
                        await printerController
                            .printingStreamProductsAddedCancel();
                        Navigator.pop(context);
                      },
                      child: Container(
                        width: isOrientation ? size.width / 7 : size.width / 3,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            border: Border.all(
                                color: AppColors.purpleColor, width: 2)),
                        margin: EdgeInsets.symmetric(vertical: 5),
                        child: ARText(
                          title: LocaleKeys.cancel.tr(),
                          size: PSize.medium,
                          fontColor: AppColors.purpleColor,
                        ),
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }

  knowledgeProducts(BuildContext context) {
    return Container(
      color: AppColors.white,
      child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                SearchWidget(
                  controller: printerController.productsAddedFilterController,
                  onChanged: printerController.productsAddedFilter,
                  width: isOrientation ? size.width / 2.5 : size.width / 2,
                ),
              ],
            ),
            Container(
              decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  border: const Border(
                      top: BorderSide(color: AppColors.grey),
                      bottom: BorderSide(color: AppColors.grey))),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  customFiled(size, 20, "", null,
                      color: Theme.of(context).primaryColor),
                  customFiled(size, isOrientation ? 20 : 5, "رقم المنتج", null,
                      color: Theme.of(context).primaryColor),
                  customFiled(
                      size, isOrientation ? 7 : 3, LocaleKeys.name.tr(), null,
                      color: Theme.of(context).primaryColor),
                  customFiled(
                      size, isOrientation ? 12 : 4, LocaleKeys.code.tr(), null,
                      color: Theme.of(context).primaryColor),
                ],
              ),
            ),
            Expanded(
              child: Container(
                color: Theme.of(context).cardColor,
                child: printerController.productsAddedList.isNotEmpty
                    ? ListView.builder(
                        itemCount: printerController.productsAddedList.length,
                        padding: EdgeInsets.symmetric(
                            vertical: size.height * 0.0,
                            horizontal: size.width * 0.00),
                        scrollDirection: Axis.vertical,
                        itemBuilder: (context, index) {
                          return InkWell(
                            onTap: () async {},
                            child: Container(
                              decoration: BoxDecoration(
                                  color: index % 2 != 0
                                      ? Theme.of(context).cardColor
                                      : Theme.of(context)
                                          .scaffoldBackgroundColor,
                                  border: Border(
                                      top: BorderSide(color: AppColors.grey),
                                      bottom:
                                          BorderSide(color: AppColors.grey))),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  customFiled(
                                    size,
                                    20,
                                    printerController
                                        .productsAddedList[index].id
                                        .toString(),
                                    Checkbox(
                                      activeColor: AppColors.purpleColor,
                                      shape: CircleBorder(eccentricity: 0.3),
                                      hoverColor: AppColors.purpleColor,
                                      focusColor: AppColors.purpleColor,
                                      materialTapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                      checkColor: AppColors.purpleColor,
                                      splashRadius: 10,
                                      visualDensity: VisualDensity.standard,
                                      side: BorderSide(
                                          color: AppColors.purpleColor,
                                          width: 2),
                                      fillColor: MaterialStateProperty.all(
                                          Colors.white),
                                      overlayColor: MaterialStateProperty.all(
                                          Colors.blue),
                                      value: printerController
                                              .productsAddedList[index]
                                              .addProduct ??
                                          false,
                                      onChanged: (bool? value) {
                                        printerController
                                            .setAddedProductList(index);
                                      },
                                    ),
                                  ),
                                  customFiled(
                                      size,
                                      isOrientation ? 20 : 5,
                                      printerController
                                          .productsAddedList[index].id
                                          .toString(),
                                      null),
                                  customFiled(
                                      size,
                                      isOrientation ? 7 : 3,
                                      printerController
                                          .productsAddedList[index].name
                                          .toString(),
                                      null),
                                  customFiled(
                                      size,
                                      isOrientation ? 12 : 4,
                                      printerController
                                          .productsAddedList[index].code
                                          .toString(),
                                      null),
                                ],
                              ),
                            ),
                          );
                        },
                      )
                    : Container(
                        height: size.height,
                        width: size.width,
                        alignment: Alignment.center,
                        child: ARText(
                          title: LocaleKeys.No_results_found.tr(),
                          size: PSize.small,
                        )),
              ),
            )
          ]),
    );
  }

  knowledgeNotProducts(BuildContext context) {
    return Container(
      color: AppColors.white,
      child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                SearchWidget(
                  controller: printerController.productsFilterController,
                  onChanged: printerController.productsFilter,
                  width: isOrientation ? size.width / 2.5 : size.width / 2,
                ),
              ],
            ),
            Container(
              decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  border: const Border(
                      top: BorderSide(color: AppColors.grey),
                      bottom: BorderSide(color: AppColors.grey))),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  customFiled(size, 20, "", null,
                      color: Theme.of(context).primaryColor),
                  customFiled(size, isOrientation ? 20 : 5, "رقم المنتج", null,
                      color: Theme.of(context).primaryColor),
                  customFiled(
                      size, isOrientation ? 7 : 3, LocaleKeys.name.tr(), null,
                      color: Theme.of(context).primaryColor),
                  customFiled(
                      size, isOrientation ? 12 : 4, LocaleKeys.code.tr(), null,
                      color: Theme.of(context).primaryColor),
                ],
              ),
            ),
            Expanded(
              child: Container(
                color: Theme.of(context).cardColor,
                child: printerController.productsList.isNotEmpty
                    ? ListView.builder(
                        itemCount: printerController.productsList.length,
                        controller: printerController.scrollController,
                        padding: EdgeInsets.symmetric(
                            vertical: size.height * 0.0,
                            horizontal: size.width * 0.00),
                        scrollDirection: Axis.vertical,
                        itemBuilder: (context, index) {
                          return InkWell(
                            onTap: () async {},
                            child: Container(
                              decoration: BoxDecoration(
                                  color: index % 2 != 0
                                      ? Theme.of(context).cardColor
                                      : Theme.of(context)
                                          .scaffoldBackgroundColor,
                                  border: Border(
                                      top: BorderSide(color: AppColors.grey),
                                      bottom:
                                          BorderSide(color: AppColors.grey))),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  customFiled(
                                    size,
                                    20,
                                    printerController.productsList[index].id
                                        .toString(),
                                    Checkbox(
                                      activeColor: AppColors.purpleColor,
                                      shape: CircleBorder(eccentricity: 0.3),
                                      hoverColor: AppColors.purpleColor,
                                      focusColor: AppColors.purpleColor,
                                      materialTapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                      checkColor: AppColors.purpleColor,
                                      splashRadius: 10,
                                      visualDensity: VisualDensity.standard,
                                      side: BorderSide(
                                          color: AppColors.purpleColor,
                                          width: 2),
                                      fillColor: MaterialStateProperty.all(
                                          Colors.white),
                                      overlayColor: MaterialStateProperty.all(
                                          Colors.blue),
                                      value: printerController
                                              .productsList[index].addProduct ??
                                          false,
                                      onChanged: (bool? value) {
                                        printerController
                                            .setAddProductList(index);
                                      },
                                    ),
                                  ),
                                  customFiled(
                                      size,
                                      isOrientation ? 20 : 5,
                                      printerController.productsList[index].id
                                          .toString(),
                                      null),
                                  customFiled(
                                      size,
                                      isOrientation ? 7 : 3,
                                      printerController.productsList[index].name
                                          .toString(),
                                      null),
                                  customFiled(
                                      size,
                                      isOrientation ? 12 : 4,
                                      printerController.productsList[index].code
                                          .toString(),
                                      null),
                                ],
                              ),
                            ),
                          );
                        },
                      )
                    : Container(
                        height: size.height,
                        width: size.width,
                        alignment: Alignment.center,
                        child: ARText(
                          title: LocaleKeys.No_results_found.tr(),
                          size: PSize.small,
                        )),
              ),
            )
          ]),
    );
  }
}

addPrinterPreferencesProduct(BuildContext context) {
  bool isOrientation =
      MediaQuery.of(context).orientation == Orientation.landscape;
  return isOrientation
      ? showAnimatedDialog(
          context: context,
          barrierDismissible: true,
          builder: (BuildContext context) {
            return Dialog(
                shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(25.0))),
                child: PrinterPreferencesProduct());
          },
          animationType: DialogTransitionType.slideFromBottom,
          curve: Curves.fastOutSlowIn,
          duration: Duration(milliseconds: 500),
        )
      : showModalBottomSheet(
          shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(100.0))),
          context: context,
          isScrollControlled: true,
          builder: (context) => SingleChildScrollView(
                child: PrinterPreferencesProduct(),
              ));
}

class PrinterPreferencesCategories extends StatelessWidget {
  PrinterPreferencesCategories({Key? key});
  late Size size;
  late PrinterController printerController;
  late bool isOrientation;

  @override
  Widget build(BuildContext context) {
    size = MediaQuery.of(context).size;
    printerController = Provider.of(context);
    isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
    return bodyWidget(context);
  }

  Widget bodyWidget(BuildContext context) {
    return SizedBox(
      width: isOrientation ? size.width * 0.5 : size.width,
      height: isOrientation ? null: size.height*0.9,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
              flex: 1,
              child: Container(
                decoration: BoxDecoration(
                    color: AppColors.purpleColor,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(25),
                      topRight: Radius.circular(25),
                    )),
                width: double.infinity,
                child: ARText(
                  title: "${LocaleKeys.add.tr()} ${LocaleKeys.categories.tr()}",
                  size: PSize.medium,
                  fontColor: AppColors.white,
                ),
              )),
          Expanded(
              flex: 1,
              child: Container(
                color: AppColors.white,
                child: Row(
                  children: [
                    customButton(LocaleKeys.knowledge_categories.tr(), 1, size,
                        () {
                      printerController.setType(1);
                    }, printerController.addProductsType),
                    customButton(
                        LocaleKeys.knowledge_not_categories.tr(), 2, size, () {
                      printerController.setType(2);
                    }, printerController.addProductsType),
                  ],
                ),
              )),
          Expanded(
              flex: 7,
              child: printerController.addProductsType == 1
                  ? knowledgeCategories(context)
                  : knowledgeNotCategories(context)),
          Expanded(
              flex: 1,
              child: Container(
                color: AppColors.white,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    InkWell(
                      onTap: () async {
                        await printerController
                            .addPrintingStreamCategoriesToList();
                      },
                      child: Container(
                        width: isOrientation ? size.width / 7 : size.width / 3,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            border: Border.all(
                                color: AppColors.purpleColor, width: 2)),
                        margin: EdgeInsets.symmetric(vertical: 5),
                        child: ARText(
                          title: LocaleKeys.add.tr(),
                          size: PSize.medium,
                          fontColor: AppColors.purpleColor,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () async {
                        if (printerController.addProductsType == 1) {
                          printerController
                              .printingStreamCategoriesAddedCancel();
                          printerController.restCategoriesAddedList();
                        } else {
                          printerController.printingStreamCategoriesCancel();
                        }
                      },
                      child: Container(
                        color: AppColors.purpleColor,
                        width: isOrientation ? size.width / 7 : size.width / 3,
                        alignment: Alignment.center,
                        margin: EdgeInsets.symmetric(vertical: 5),
                        child: ARText(
                          title: LocaleKeys.delete.tr(),
                          size: PSize.medium,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () async {
                        await printerController
                            .printingStreamCategoriesAddedCancel();
                        Navigator.pop(context);
                      },
                      child: Container(
                        width: isOrientation ? size.width / 7 : size.width / 3,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            border: Border.all(
                                color: AppColors.purpleColor, width: 2)),
                        margin: EdgeInsets.symmetric(vertical: 5),
                        child: ARText(
                          title: LocaleKeys.cancel.tr(),
                          size: PSize.medium,
                          fontColor: AppColors.purpleColor,
                        ),
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }

  knowledgeCategories(BuildContext context) {
    return Container(
      color: AppColors.white,
      child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                SearchWidget(
                  controller: printerController.categoriesAddedFilterController,
                  onChanged: printerController.categoriesAddedFilter,
                  width: isOrientation ? size.width / 2.5 : size.width / 2,
                ),
              ],
            ),
            Container(
              decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  border: const Border(
                      top: BorderSide(color: AppColors.grey),
                      bottom: BorderSide(color: AppColors.grey))),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  customFiled(size, 20, "", null,
                      color: Theme.of(context).primaryColor),
                  customFiled(size, isOrientation ? 14 : 5, "ID", null,
                      color: Theme.of(context).primaryColor),
                  customFiled(
                      size, isOrientation ? 5 : 3, LocaleKeys.name.tr(), null,
                      color: Theme.of(context).primaryColor),
                ],
              ),
            ),
            Expanded(
              child: Container(
                color: Theme.of(context).cardColor,
                child: printerController.categoriesAddedList.isNotEmpty
                    ? ListView.builder(
                        itemCount: printerController.categoriesAddedList.length,
                        padding: EdgeInsets.symmetric(
                            vertical: size.height * 0.0,
                            horizontal: size.width * 0.00),
                        scrollDirection: Axis.vertical,
                        itemBuilder: (context, index) {
                          return InkWell(
                            onTap: () async {},
                            child: Container(
                              decoration: BoxDecoration(
                                  color: index % 2 != 0
                                      ? Theme.of(context).cardColor
                                      : Theme.of(context)
                                          .scaffoldBackgroundColor,
                                  border: Border(
                                      top: BorderSide(color: AppColors.grey),
                                      bottom:
                                          BorderSide(color: AppColors.grey))),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  customFiled(
                                    size,
                                    20,
                                    printerController
                                        .categoriesAddedList[index].id
                                        .toString(),
                                    Checkbox(
                                      activeColor: AppColors.purpleColor,
                                      shape: CircleBorder(eccentricity: 0.3),
                                      hoverColor: AppColors.purpleColor,
                                      focusColor: AppColors.purpleColor,
                                      materialTapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                      checkColor: AppColors.purpleColor,
                                      splashRadius: 10,
                                      visualDensity: VisualDensity.standard,
                                      side: BorderSide(
                                          color: AppColors.purpleColor,
                                          width: 2),
                                      fillColor: MaterialStateProperty.all(
                                          Colors.white),
                                      overlayColor: MaterialStateProperty.all(
                                          Colors.blue),
                                      value: printerController
                                              .categoriesAddedList[index]
                                              .addCategory ??
                                          false,
                                      onChanged: (bool? value) {
                                        printerController
                                            .setAddedCategoriesList(index);
                                      },
                                    ),
                                  ),
                                  customFiled(
                                      size,
                                      isOrientation ? 14 : 5,
                                      printerController
                                          .categoriesAddedList[index].id
                                          .toString(),
                                      null),
                                  customFiled(
                                      size,
                                      isOrientation ? 5 : 3,
                                      printerController
                                          .categoriesAddedList[index].name
                                          .toString(),
                                      null),
                                ],
                              ),
                            ),
                          );
                        },
                      )
                    : Container(
                        height: size.height,
                        width: size.width,
                        alignment: Alignment.center,
                        child: ARText(
                          title: LocaleKeys.No_results_found.tr(),
                          size: PSize.small,
                        )),
              ),
            )
          ]),
    );
  }

  knowledgeNotCategories(BuildContext context) {
    return Container(
      color: AppColors.white,
      child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                SearchWidget(
                  controller: printerController.categoriesFilterController,
                  onChanged: printerController.categoriesFilter,
                  width: isOrientation ? size.width / 2.5 : size.width / 2,
                ),
              ],
            ),
            Container(
              decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  border: const Border(
                      top: BorderSide(color: AppColors.grey),
                      bottom: BorderSide(color: AppColors.grey))),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  customFiled(size, 20, "", null,
                      color: Theme.of(context).primaryColor),
                  customFiled(size, isOrientation ? 10 : 5, "ID", null,
                      color: Theme.of(context).primaryColor),
                  customFiled(
                      size, isOrientation ? 7 : 3, LocaleKeys.name.tr(), null,
                      color: Theme.of(context).primaryColor),
                ],
              ),
            ),
            Expanded(
              child: Container(
                color: Theme.of(context).cardColor,
                child: printerController.categoriesList.isNotEmpty
                    ? ListView.builder(
                        itemCount: printerController.categoriesList.length,
                        padding: EdgeInsets.symmetric(
                            vertical: size.height * 0.0,
                            horizontal: size.width * 0.00),
                        scrollDirection: Axis.vertical,
                        itemBuilder: (context, index) {
                          return InkWell(
                            onTap: () async {},
                            child: Container(
                              decoration: BoxDecoration(
                                  color: index % 2 != 0
                                      ? Theme.of(context).cardColor
                                      : Theme.of(context)
                                          .scaffoldBackgroundColor,
                                  border: Border(
                                      top: BorderSide(color: AppColors.grey),
                                      bottom:
                                          BorderSide(color: AppColors.grey))),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  customFiled(
                                    size,
                                    20,
                                    printerController.categoriesList[index].id
                                        .toString(),
                                    Checkbox(
                                      activeColor: AppColors.purpleColor,
                                      shape: CircleBorder(eccentricity: 0.3),
                                      hoverColor: AppColors.purpleColor,
                                      focusColor: AppColors.purpleColor,
                                      materialTapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                      checkColor: AppColors.purpleColor,
                                      splashRadius: 10,
                                      visualDensity: VisualDensity.standard,
                                      side: BorderSide(
                                          color: AppColors.purpleColor,
                                          width: 2),
                                      fillColor: MaterialStateProperty.all(
                                          Colors.white),
                                      overlayColor: MaterialStateProperty.all(
                                          Colors.blue),
                                      value: printerController
                                              .categoriesList[index]
                                              .addCategory ??
                                          false,
                                      onChanged: (bool? value) {
                                        printerController
                                            .setAddCategoriesList(index);
                                      },
                                    ),
                                  ),
                                  customFiled(
                                      size,
                                      isOrientation ? 10 : 5,
                                      printerController.categoriesList[index].id
                                          .toString(),
                                      null),
                                  customFiled(
                                      size,
                                      isOrientation ? 7 : 3,
                                      printerController
                                          .categoriesList[index].name
                                          .toString(),
                                      null),
                                ],
                              ),
                            ),
                          );
                        },
                      )
                    : Container(
                        height: size.height,
                        width: size.width,
                        alignment: Alignment.center,
                        child: ARText(
                          title: LocaleKeys.No_results_found.tr(),
                          size: PSize.small,
                        )),
              ),
            )
          ]),
    );
  }
}

addPrinterPreferencesCategories(BuildContext context) {
  bool isOrientation =
      MediaQuery.of(context).orientation == Orientation.landscape;
  return isOrientation
      ? showAnimatedDialog(
          context: context,
          barrierDismissible: true,
          builder: (BuildContext context) {
            return Dialog(
                shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(25.0))),
                child: PrinterPreferencesCategories());
          },
          animationType: DialogTransitionType.slideFromBottom,
          curve: Curves.fastOutSlowIn,
          duration: Duration(milliseconds: 500),
        )
      : showModalBottomSheet(
          shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(100.0))),
          context: context,
          isScrollControlled: true,
          builder: (context) => SingleChildScrollView(
                child: PrinterPreferencesCategories(),
              ));
}

customFiled(Size size, width, title, child,
    {Color? color, double? height, alignment, Alignment? alignments}) {
  return Container(
    width: size.width / width,
    height: height ?? size.height * 0.05,
    alignment: alignments,
    margin: EdgeInsets.symmetric(horizontal: size.width * 0.00),
    child: child ??
        ARText(
          title: title == "null" ? "" : title,
          size: PSize.small,
          fontColor: color ?? AppColors.black,
          mainAxisAlignment: alignment ?? MainAxisAlignment.start,
          textAlign: TextAlign.start,
        ),
  );
}
