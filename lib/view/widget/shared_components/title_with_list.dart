import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../style/app_style.dart';
import 'custom_textfield.dart';
import 'custom_texts.dart';


class ARTitleWithList<T> extends StatelessWidget {
  final String title;
  final compareFn;
  final DropdownSearchFilterFn<T>? filterFn;
  final selectedItem;
  final int maxLines;
  final double? height;
  final double? marginVertical;
  final double? width;
  final double? maxHeight;
  final items;
  final bool? mandatory;
  final bool? showSearchBox;
  final bool horizontal;
  final Color? color;
  final DropdownSearchBuilder<T> dropdownValue;
  final DropdownSearchPopupItemBuilder<T> itemBuilder;
  final itemAsString;
  final ValueChanged onChanged;
  ARTitleWithList({Key? key, required this.title,required this.compareFn,this.horizontal=false,
    this.width,this.mandatory=false,this.height,this.showSearchBox=false,this.maxHeight,
    required this.itemBuilder,required this.itemAsString,required this.onChanged,
   this.maxLines=1, this.marginVertical,this.color,this.selectedItem,this.filterFn, this.items, required this.dropdownValue,}) : super(key: key);

  @override
  Widget build(BuildContext context) {
//    double fontSize = fontSize == PSize.large ? 18.0 : fontSize == PSize.medium ? 14.0 : fontSize == PSize.small ? 12.0 : fontSize==PSize.veryLarge ?20:fontSize==PSize.veryVeryLarge ?25:fontSize==PSize.veryVeryVeryLarge ?35:10;

  Size size=MediaQuery.of(context).size;
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5,horizontal: 10),
      child: horizontal?Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          titleWidget(),
          dropListWidget(context,size)
        ],
      ):Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          titleWidget(),
          dropListWidget(context,size)
        ],),
    );
  }
  titleWidget(){
    return Row(
      children: [
        ARText(
          title:title,
          size: PSize.small,
          fontColor: AppColors.black,
        ),
        mandatory!?ARText(
          title:" *",
          size: PSize.small,
          fontColor: AppColors.red,
        ):Container(),

      ],
    );
  }
  dropListWidget(BuildContext context,Size size){
    return          Container(
        width: width??size.width/4.5,
        height: height??size.height*0.07,
        margin: EdgeInsets.symmetric(vertical: marginVertical??size.height * 0.005),
        decoration: BoxDecoration(
            color: color??Theme.of(context).scaffoldBackgroundColor,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.grey)
        ),
        child: DropdownSearch<T>(
          items: items,
          popupProps: PopupPropsMultiSelection.menu(
            showSelectedItems: true,
            itemBuilder: itemBuilder,
            constraints :  BoxConstraints(maxHeight: maxHeight??250),
            showSearchBox: showSearchBox!,
          ),
          onChanged:onChanged,
          dropdownBuilder:dropdownValue,
          compareFn:compareFn ,
          filterFn:filterFn,
          selectedItem: selectedItem,
          itemAsString:(u) => itemAsString,
          dropdownButtonProps: const DropdownButtonProps(isVisible: true),
        ));

  }
}
