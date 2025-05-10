import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:quroosh_menu/controller/app_information_controller/app_data_controller.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/controller/invoice_print_controller/invoice_print_controller.dart';
import 'package:quroosh_menu/controller/printer_data_controller/printer_controller.dart';
import 'package:quroosh_menu/view/screen/settings_screen/widget/components/component_widget.dart';
import '../../../../../responsive_layout.dart';
import '../../../widget/shared_components/list_item_widget.dart';
import '../../../widget/shared_components/search_widget.dart';
import 'add_printer.dart';

class PrinterListDefinitions extends StatelessWidget {
  PrinterListDefinitions({Key? key});
  late AppDataController appDataController;
  late PrinterController printerConnector;
  late InvoicePrintController invoicePrintController;
  late Size size;
  late bool isOrientation;

  @override
  Widget build(BuildContext context) {
    size = MediaQuery.of(context).size;
    printerConnector = Provider.of(context);
    appDataController = Provider.of(context);
    invoicePrintController = Provider.of(context);
    isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
    return ResponsiveLayout(
        mobileBody: mobileBody(context), tabletBody: tabletBody(context));
  }

  Widget mobileBody(BuildContext context) {
    return bodyWidget(context);
  }

  Widget tabletBody(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: size.width,
          margin: EdgeInsets.symmetric(
              horizontal: size.width * 0.01, vertical: size.height * 0.01),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.purpleColor, width: 3),
          ),
          child: Column(
            children: [
              Container(
                  height: size.height / 16,
                  width: double.infinity,
                  color: AppColors.purpleColor,
                  padding: EdgeInsets.symmetric(horizontal: size.width * 0.01),
                  child: Row(
                    children: [
                      Text(LocaleKeys.add_printer.tr(),
                          style: GoogleFonts.notoKufiArabic(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18)),
                    ],
                  )),
              SizedBox(
                height: size.height * 0.01,
              ),
              bodyWidget(context)
            ],
          ),
        ),
      ],
    );
  }

  Widget bodyWidget(BuildContext context) {
    return Form(
      child: SingleChildScrollView(
        child: Container(
          height: isOrientation ? size.height / 1.35 : size.height / 1.1,
          color: Colors.white,
          margin: EdgeInsets.all(size.width * 0.01),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              SearchWidget(
                controller: printerConnector.printerFilterController,
                onChanged: printerConnector.printersFilter,
                width: isOrientation ? size.width / 2 : size.width / 1.1,
              ),
              ListItemWidget(
                title1: "ID",
                title2: LocaleKeys.name.tr(),
                title3: LocaleKeys.printer_type.tr(),
                widget: Expanded(
                  flex: 1,
                  child: InkWell(
                      onTap: () {
                        printerConnector.restProductsAddedList();
                        printerConnector.restCategoriesAddedList();
                        printerConnector.restAddPrinter();
                        printerConnector.restPrintingStream();
                        appDataController.setPrinterChild(addPrinterWidget());
                      },
                      child: Container(
                          padding: EdgeInsets.symmetric(
                              vertical: size.height * 0.01,
                              horizontal:
                                  isOrientation ? size.width * 0.015 : 0),
                          margin: EdgeInsets.symmetric(
                              vertical: size.height * 0.01,
                              horizontal:
                                  isOrientation ? size.width * 0.01 : 0),
                          decoration: BoxDecoration(
                              color: AppColors.purpleColor2,
                              borderRadius: BorderRadius.circular(10)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: ARText(
                                  title: LocaleKeys.add_printer.tr(),
                                  size: PSize.small,
                                  fontColor: AppColors.white,
                                ),
                              ),
                              SizedBox(
                                width: 5,
                              ),
                              Icon(
                                Icons.add_task_rounded,
                                size: isOrientation ? 25 : 20,
                                color: AppColors.white,
                              )
                            ],
                          ))),
                ),
              ),
              printerConnector.printersList.isNotEmpty
                  ? SizedBox(
                      height: isOrientation
                          ? size.height / 1.8
                          : size.height / 1.4,
                      child: ListView.builder(
                        itemCount: printerConnector.printersList.length,
                        padding: EdgeInsets.symmetric(
                            vertical: size.height * 0.0,
                            horizontal: size.width * 0.00),
                        scrollDirection: Axis.vertical,
                        itemBuilder: (context, index) {
                          return ListItemWidget(
                            id: printerConnector.printersList[index].id
                                .toString(),
                            title1: printerConnector.printersList[index].title
                                .toString(),
                            title2: printerConnector.printersList[index].type
                                .toString(),
                            widget: Expanded(
                              flex: 1,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  InkWell(
                                      onTap: () async {
                                        await printerConnector.deletePrinting(printerConnector.printersList[index]);
                                        invoicePrintController.getPrinters();
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                            color: AppColors.red1,
                                            borderRadius:
                                                BorderRadius.circular(100)),
                                        padding: EdgeInsets.all(isOrientation
                                            ? size.width * 0.005
                                            : size.width * 0.008),
                                        child: Icon(
                                          Icons.delete_forever_outlined,
                                          size: isOrientation
                                              ? size.width * 0.012
                                              : size.width * 0.05,
                                          color: AppColors.white,
                                        ),
                                      )),
                                  SizedBox(
                                    width: size.width * 0.01,
                                  ),
                                  InkWell(
                                      onTap: () async {
                                        await printerConnector.setPrinter(
                                            printerConnector
                                                .printersList[index]);
                                        appDataController.setPrinterChild(addPrinterWidget());
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                            color: AppColors.greenColor,
                                            borderRadius:
                                                BorderRadius.circular(100)),
                                        padding: EdgeInsets.all(isOrientation
                                            ? size.width * 0.005
                                            : size.width * 0.008),
                                        child: Icon(
                                          Icons.edit,
                                          size: isOrientation
                                              ? size.width * 0.012
                                              : size.width * 0.05,
                                          color: AppColors.white,
                                        ),
                                      )),
                                ],
                              ),
                            ),
                          );
                        },
                      ))
                  : Expanded(
                      child: Container(
                          // height: isOrientation
                          //     ? size.height / 2.55
                          //     : size.height / 1.80,
                          alignment: Alignment.center,
                          child: ARText(
                            title: LocaleKeys.No_results_found.tr(),
                            size: PSize.large,
                            fontColor: AppColors.black,
                          )),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
