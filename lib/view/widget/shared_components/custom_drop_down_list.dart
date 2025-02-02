import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';



Widget itemBuilderWidget(BuildContext context, name,id,api, bool isSelected) {
  Size size = MediaQuery.of(context).size;
  bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
  return Container(
        padding: EdgeInsets.symmetric(vertical: 10,horizontal: 5),
        decoration: BoxDecoration(
          border: Border.all(color: isSelected ? Colors.blue : Colors.white),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
        name!=null?Expanded(flex: 1,child: Container(
            alignment: Alignment.centerRight,
            width: size.width * 0.1,
            height: size.height * 0.02,
            child: ClipRRect(
                borderRadius: const BorderRadius.all(
                  Radius.circular(100),),
                child: Container(
                  alignment: Alignment.center,
                  color: isSelected
                      ? Colors.blue
                      : Colors.white,
                  child: ARText(title: name.toString(),
                    overflow: TextOverflow.ellipsis,
                    fontColor: AppColors.blueN2,
                    size: PSize.small,),
                )
            )
        )):Container(),
              Expanded(flex:6,child: ARText(title: id.toString(),
                fontColor: AppColors.black,
                overflow: TextOverflow.ellipsis,
                size: PSize.small,),),
              api!=null?Container(
                width: isOrientation?size.width * 0.01:size.width * 0.03,
                height: isOrientation?size.width * 0.01:size.width * 0.03,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: api.toString()=="1"?
                    Colors.greenAccent:Colors.red
                ),
              ):Container(),
            ]));
}
myDropdownSearcha(context,size, eText,child,{double? width,Color? color,mandatory=false,}) {
  return Container(
    margin: EdgeInsets.symmetric(vertical: size.height * 0.005,horizontal: size.width * 0.01),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            ARText(title: eText, size: PSize.medium,fontColor: AppColors.black,),
            mandatory?ARText(title: " *", size: PSize.medium,fontColor: Colors.red,):Container(),
          ],
        ),        Container(
            width: width??size.width/4.5,
            height: size.height*0.065,
            margin: EdgeInsets.symmetric(vertical: size.height * 0.005),
            decoration: BoxDecoration(
              color: color??Theme.of(context).scaffoldBackgroundColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: child
        )
      ],),
  );
}
myDropdownSearchFilter(context,size,child,{double? width,Color? color}) {
  return Container(
    width: width??size.width / 8,
    height: size.height * 0.06,
    decoration:  BoxDecoration(
      color: color??Theme.of(context).cardColor,
      borderRadius: BorderRadius.circular(10),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: 5,
          spreadRadius: 1,
          offset: Offset(0, 0),
        ),
      ],
    ),
    child:child ,
  );
}
myDropDownProps(context,title) {
  Size size = MediaQuery.of(context).size;
  return DropDownDecoratorProps(
      dropdownSearchDecoration: InputDecoration(
        border:InputBorder.none,
        contentPadding: EdgeInsets.symmetric(horizontal: size.width*0.005,vertical: size.width*0.005,),
        label: ARText(title: title, size: PSize.medium,fontColor: AppColors.purpleColor,),
        labelStyle: Theme.of(context).textTheme.titleMedium,
      ),
      baseStyle: Theme.of(context).textTheme.titleSmall,
      textAlignVertical:TextAlignVertical.top
  );
}
myDropDownProps3() {
  return DropDownDecoratorProps(
      dropdownSearchDecoration: InputDecoration(
        border:InputBorder.none,
  ));
}
myDropDownProps1(context) {
  Size size = MediaQuery.of(context).size;
  return DropDownDecoratorProps(
      dropdownSearchDecoration: InputDecoration(
        border:InputBorder.none,
        contentPadding: EdgeInsets.symmetric(horizontal: size.width*0.005,vertical: size.width*0.005,),
        labelStyle: Theme.of(context).textTheme.titleSmall,
      ),
      baseStyle: Theme.of(context).textTheme.titleSmall,
      textAlignVertical:TextAlignVertical.top
  );
}
Widget dropdownBuilderWidget(title,size){
  return Container(
    width: double.infinity,
    height: double.infinity,
    padding: EdgeInsets.symmetric(horizontal: size.width*0.005),
    child: ARText(title: title??"",
      fontColor: AppColors.black,

      size: PSize.medium,),
  );
}

