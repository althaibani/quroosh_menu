import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/model/database/database_model/companies.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animated_dialog_updated/flutter_animated_dialog.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../model/database/database_model/drop_down_model.dart';



class DialogOrderFilter  extends StatelessWidget {
  const DialogOrderFilter({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    bool isOrientation= MediaQuery.of(context).orientation == Orientation.landscape;
    OrderController orderController=Provider.of(context);
    CustomerController customerController=Provider.of(context);
    AppDataController appDataController=Provider.of(context);
    ServerSocket serverSocket=Provider.of(context);
    return SizedBox(
      height: isOrientation?size.height*0.9:size.height*0.7,
      width:  isOrientation?size.width*0.7:size.width,
      child:Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                  width: double.infinity,
                  child: ARText(title: LocaleKeys.Filter.tr(),
                    size: PSize.medium,
                    fontColor: AppColors.white,
                  ),
                )),


            isOrientation?Expanded(flex: 1,
                child:Container(
                  color: AppColors.white,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Expanded(flex: 1,
                          child:Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Expanded(flex: 1,
                                  child:ARText(title: LocaleKeys.customer.tr(),
                                    size: PSize.medium,
                                    fontColor: AppColors.black,

                                  )),
                              Expanded(flex:4,child: Container(
                                margin: EdgeInsets.symmetric(horizontal: size.width * 0.025,vertical: 7),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(25)
                                ),
                                child: DropdownSearch<Companies>(
                                  items: customerController.customerList,
                                  popupProps: PopupPropsMultiSelection.menu(
                                    showSelectedItems: true,
                                    constraints: BoxConstraints(maxHeight: 120),
                                    itemBuilder: (BuildContext context,Companies ca,bool isSelected){
                                      return itemBuilderWidget(context,null, ca.company,null,isSelected);
                                    },
                                  ),
                                  onChanged: (Companies? value){
                                    orderController.setCustomerFilter(value!);
                                  }, dropdownBuilder: (context, unitsSelection){
                                  return  dropdownBuilderWidget(unitsSelection?.company??"",size);
                                },
                                  compareFn: (item, sItem) => item.company == sItem.company,
                                  selectedItem: orderController.customerFilter,
                                  itemAsString: (Companies u) => "${u.company}",
                                  filterFn: (Companies item, String filter) =>
                                      item.company.toLowerCase().contains(filter.toLowerCase()),
                                  dropdownButtonProps: const DropdownButtonProps(
                                      isVisible: false
                                  ),
                                  //dropdownDecoratorProps: myDropDownProps(LocaleKeys.customer.tr(),size),
                                ),)),
                            ],
                          )),
                      Expanded(flex: 1,
                          child:Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Expanded(flex: 1,
                                  child:ARText(title: LocaleKeys.Order_status.tr(),
                                    size: PSize.medium,
                                    fontColor: AppColors.black,

                                  )),
                              Expanded(flex:4,child: Container(
                                margin: EdgeInsets.symmetric(horizontal: size.width * 0.025,vertical: 7),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(25)
                                ),
                                child: DropdownSearch<DropDownModel2>(
                                  items: orderController.orderStatueList,
                                  popupProps: PopupPropsMultiSelection.menu(
                                    showSelectedItems: true,
                                    constraints: BoxConstraints(maxHeight: 120),
                                    itemBuilder: (BuildContext context,DropDownModel2 ca,bool isSelected){
                                      return itemBuilderWidget(context,null, context.locale.toString()=="ar_EG"?ca.name:ca.Ename,null,isSelected);
                                    },
                                  ),
                                  onChanged: (DropDownModel2? value){
                                    orderController.setOrderStatue(value!);
                                  }, dropdownBuilder: (context, unitsSelection){
                                  return  dropdownBuilderWidget(context.locale.toString()=="ar_EG"?unitsSelection?.name??"":unitsSelection?.Ename??"",size);
                                },
                                  compareFn: (item, sItem) => item.name == sItem.name,
                                  selectedItem: orderController.orderStatue,
                                  itemAsString: (DropDownModel2 u) => "${u.name}",
                                  filterFn: (DropDownModel2 item, String filter) =>
                                      item.name.toLowerCase().contains(filter.toLowerCase()),
                                  dropdownButtonProps: const DropdownButtonProps(
                                      isVisible: false
                                  ),
                                  //dropdownDecoratorProps: myDropDownProps(LocaleKeys.customer.tr(),size),
                                ),)),
                            ],
                          )),
                    ],
                  ),
                )):
            Container(),

            isOrientation?Container():Expanded(flex: 1,
                child:Container(
                    color: AppColors.white,
                    child:Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Expanded(flex: 1,
                            child:ARText(title: LocaleKeys.Order_status.tr(),
                              size: PSize.medium,
                              fontColor: AppColors.black,

                            )),
                        Expanded(flex:4,child: Container(
                          margin: EdgeInsets.symmetric(horizontal: size.width * 0.025,vertical: 7),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(25)
                          ),
                          child: DropdownSearch<DropDownModel2>(
                            items: orderController.orderStatueList,
                            popupProps: PopupPropsMultiSelection.menu(
                              showSelectedItems: true,
                              constraints: BoxConstraints(maxHeight: 120),
                              itemBuilder: (BuildContext context,DropDownModel2 ca,bool isSelected){
                                return itemBuilderWidget(context,null, context.locale.toString()=="ar_EG"?ca.name:ca.Ename,null,isSelected);
                              },
                            ),
                            onChanged: (DropDownModel2? value){
                              orderController.setOrderStatue(value!);
                            }, dropdownBuilder: (context, unitsSelection){
                            return  dropdownBuilderWidget(context.locale.toString()=="ar_EG"?unitsSelection?.name??"":unitsSelection?.Ename??"",size);
                          },
                            compareFn: (item, sItem) => item.name == sItem.name,
                            selectedItem: orderController.orderStatue,
                            itemAsString: (DropDownModel2 u) => "${u.name}",
                            filterFn: (DropDownModel2 item, String filter) =>
                                item.name.toLowerCase().contains(filter.toLowerCase()),
                            dropdownButtonProps: const DropdownButtonProps(
                                isVisible: false
                            ),
                            //dropdownDecoratorProps: myDropDownProps(LocaleKeys.customer.tr(),size),
                          ),)),
                      ],
                    ))),

            isOrientation?Container():Expanded(flex: 1,
                child:Container(
                  color: AppColors.white,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Expanded(flex: 1,
                          child:ARText(title: LocaleKeys.customer.tr(),
                            size: PSize.medium,
                            fontColor: AppColors.black,

                          )),
                      Expanded(flex:3,child: Container(
                        margin: EdgeInsets.symmetric(horizontal: size.width * 0.025,vertical: 7),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(25)
                        ),
                        child: DropdownSearch<Companies>(
                          items: customerController.customerList,
                          popupProps: PopupPropsMultiSelection.menu(
                            showSelectedItems: true,
                            constraints: BoxConstraints(maxHeight: 120),
                            itemBuilder: (BuildContext context,Companies ca,bool isSelected){
                              return itemBuilderWidget(context,null, ca.company,null,isSelected);
                            },
                          ),
                          onChanged: (Companies? value){
                            orderController.setCustomerFilter(value!);
                          }, dropdownBuilder: (context, unitsSelection){
                          return  dropdownBuilderWidget(unitsSelection?.company??"",size);
                        },
                          compareFn: (item, sItem) => item.company == sItem.company,
                          selectedItem: orderController.customerFilter,
                          itemAsString: (Companies u) => "${u.company}",
                          filterFn: (Companies item, String filter) =>
                              item.company.toLowerCase().contains(filter.toLowerCase()),
                          dropdownButtonProps: const DropdownButtonProps(
                              isVisible: false
                          ),
                          //dropdownDecoratorProps: myDropDownProps(LocaleKeys.customer.tr(),size),
                        ),)),
                    ],
                  )
                )),

            Expanded(flex: isOrientation?7:8,
                child:Container(
                  color: AppColors.white,
                  child: TableCalendar(
                    lastDay: DateTime.utc(2025),
                    firstDay: DateTime.utc(2018),
                    focusedDay: orderController.focusedDay,
                    dayHitTestBehavior:HitTestBehavior.translucent,
                    selectedDayPredicate: (day) => isSameDay(orderController.selectedDay, day),
                    rangeStartDay: orderController.rangeStart,
                    rangeEndDay: orderController.rangeEnd,
                    calendarFormat: orderController.calendarFormat,
                    daysOfWeekVisible: true,
                    daysOfWeekHeight: 16,
                    rowHeight:45,
                    rangeSelectionMode: orderController.rangeSelectionMode,
                    calendarStyle: CalendarStyle(
                      rangeStartDecoration:BoxDecoration(
                        color: Theme.of(context).primaryColor,
                        shape: BoxShape.circle,
                      ),
                      rangeEndDecoration:BoxDecoration(
                        color: Theme.of(context).primaryColor,
                        shape: BoxShape.circle,
                      ),
                      rangeHighlightColor:Theme.of(context).primaryColor,
                      todayDecoration:BoxDecoration(
                        color: Theme.of(context).primaryColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    onDaySelected: (selectedDay, focusedDay) {
                      if (!isSameDay(orderController.selectedDay, selectedDay)) {
                        orderController.setCalendarDate(selectedDay,selectedDay);
                      }
                    },
                    onRangeSelected: (start, end, focusedDay) {
                      orderController.setCalendarRangeDate(start,end,focusedDay);
                    },
                    onFormatChanged: (format) {
                      if (orderController.calendarFormat != format) {
                        orderController.setCalendarFormat(format);
                        print("object");
                      }
                    },

                    onPageChanged: (focusedDay) {
                      orderController.setFocusedDay(focusedDay);
                      print("object");
                    },

                  ),
                )),
            Expanded(flex: 1,
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: isOrientation?BorderRadius.only(
                      bottomLeft: Radius.circular(25),
                      bottomRight: Radius.circular(25),
                    ):BorderRadius.only()
                  ),
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      InkWell(
                        onTap: () async {
                          if(await NetworkCheckerImplement().getLocalIPAddress()!=''&&appDataController.connectCashier.type==1){
                            if(orderController.rangeStart!=null&&orderController.rangeEnd!=null){
                              orderController.getOrderFromServer(appDataController,serverSocket);
                              Navigator.pop(context);
                            }else if(orderController.rangeStart!=null){
                              orderController.getOrderFromServer(appDataController,serverSocket);
                              Navigator.pop(context);
                            }else{
                              ToastWidget.getToastModel(LocaleKeys.Please_select_date.tr(), context);
                            }
                          }else{
                            if(orderController.rangeStart!=null&&orderController.rangeEnd!=null){
                              orderController.getOrderForScreen(appDataController,first: false);
                              Navigator.pop(context);
                            }else if(orderController.rangeStart!=null){
                              orderController.getOrderForScreen(appDataController,first: false);
                              Navigator.pop(context);
                            }else{
                              ToastWidget.getToastModel(LocaleKeys.Please_select_date.tr(), context);
                            }
                          }
                        },
                        child: Container(
                          color: AppColors.purpleColor,
                          width: isOrientation?size.width/4:size.width/2.5,
                          alignment: Alignment.center,
                          child: ARText(title:LocaleKeys.ok.tr(), size: PSize.medium,),
                        ),
                      ),
                      InkWell(
                        onTap: () async {
                          Navigator.pop(context);
                        },
                        child: Container(
                          width: isOrientation?size.width/4:size.width/2.5,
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
          ]),
    );
  }

}


dialogOrderFilter(BuildContext context,{bool order=false}) {
  bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
  return isOrientation?showAnimatedDialog(
    context: context,
    barrierDismissible: true,
    builder: (BuildContext context) {
      return Dialog(
          shape: const RoundedRectangleBorder(borderRadius:
          BorderRadius.all(Radius.circular(25.0))),
          child: DialogOrderFilter());},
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
            child: DialogOrderFilter(),
          )
  );
}