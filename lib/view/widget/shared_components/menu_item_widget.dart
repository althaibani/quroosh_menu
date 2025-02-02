import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../model/selection_button_data.dart';



class MenuItems extends StatelessWidget {
  final int initialSelected;
  const MenuItems({Key?key,required this.initialSelected});


  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    CartController cartController=Provider.of(context);
    return Container(
      height: initialSelected==5?size.height*0.9:size.height,
      decoration: BoxDecoration(
        color: AppColors.white,
      ),

      child: SingleChildScrollView(
        controller: ScrollController(),
        child: Column(
          children: [

            const SizedBox(height: 10 ),
            SelectionButton(
              selectionType: 0,
              data: dataMenu.map(
                    (e) => SelectionButtonData(
                  icon: e.icon,
                      label: e.label,
                      labelEn: e.labelEn,
                  data2: e.data2,
                      type: e.type, child: e.child,
                ),
              ).toList(),
              initialSelected: initialSelected,
              onSelected: (index, value) {
                if(index!=initialSelected){
                  if(index==0){
                  Navigator.of(context).pushNamedAndRemoveUntil('/MenuScreen', (Route<dynamic> route) => false);
                }else if(index==2){
                    if(cartController.saleItemsList.isNotEmpty){
                      //RouteHelper.getPage(PaymentScreen(), context);
                    }else{
                      ToastWidget.getToastModel(LocaleKeys.cart_is_empty.tr(), context);
                    }
                }else{
                  RouteHelper.getPage(value.child, context);
                }
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
class SelectionButton extends StatefulWidget {
  const SelectionButton({
    this.initialSelected = 0,
    required this.selectionType,
    required this.data,
    required this.onSelected,
    Key? key,
  }) : super(key: key);

  final int initialSelected;
  final int selectionType;
  final List<SelectionButtonData> data;
  final Function(int index, SelectionButtonData value) onSelected;

  @override
  State<SelectionButton> createState() => _SelectionButtonState();
}

class _SelectionButtonState extends State<SelectionButton> {
  late int selected;

  @override
  void initState() {
    super.initState();
    selected = widget.initialSelected;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: widget.data.asMap().entries.map((e) {
        final index = e.key;
        final data = e.value;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5),
          child: _Button(
            selected: selected == index,
            selectionType: widget.selectionType,
            onPressed: () {
              widget.onSelected(index, data);
              setState(() {
                selected = index;
              });
            },
            data: data,
          ),
        );
      }).toList(),
    );
  }
}

class _Button extends StatelessWidget {
  const _Button({
    required this.selectionType,
    required this.selected,
    required this.data,
    required this.onPressed,
    Key? key,
  }) : super(key: key);

  final int selectionType;
  final bool selected;
  final SelectionButtonData data;
  final Function() onPressed;

  @override
  Widget build(BuildContext context) {
    AppDataController appDataController = Provider.of(context);
    return Column(
        children: [
          selectionType != 1 ? Material(
              color: (!selected)
                  ? Theme
                  .of(context)
                  .cardColor
                  : Theme
                  .of(context)
                  .primaryColor,
              borderRadius: BorderRadius.circular(20),
              child: InkWell(
                  onTap: onPressed,
                  borderRadius: BorderRadius.circular(20),
                  child: Padding(
                      padding: EdgeInsets.symmetric(
                          vertical: selectionType == 1 ? data.type == 1 ? data
                              .data2 != null ? 15 : 20 : 10 : 15, horizontal: 3),
                      child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _icon((!selected) ? data.icon : data.icon, context),
                            data.label != "" ? ARText(
                              title: context.locale.toString() == "ar_EG" ? data
                                  .label : data.labelEn,
                              size: PSize.verySmall,maxLines: 2,
                              fontColor: selected ? AppColors.white : AppColors
                                  .black,) : Container(),
                          ])))) :
          InkWell(
            onTap: onPressed,
            child: Container(
                padding: EdgeInsets.symmetric(
                    vertical: selectionType == 1 ? data.type == 1 ? data
                        .data2 != null ? 18 : 20 : 10 : 15, horizontal: 5),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    bottomLeft: Radius.circular(30),
                  ),
                  border: Border(
                    right: BorderSide(
                        color: Colors.blue, width: selected ? 15 : 1),
                    left: BorderSide(
                        color: Colors.blue, width: selected ? 3 : 1),
                    top: BorderSide(
                        color: Colors.blue, width: selected ? 3 : 1),
                    bottom: BorderSide(
                        color: Colors.blue, width: selected ? 3 : 1),
                  ),
                  boxShadow: [
                    selected ? BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 1,
                      spreadRadius: 4,
                      offset: const Offset(0, 0),
                    ) : BoxShadow(),
                  ],

                ),
                child:
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _icon((!selected) ? data.icon : data.icon, context),
                    Expanded(child: ARText(
                      title: context.locale.toString() == "ar_EG"
                          ? data.label
                          : data.labelEn,
                      size: PSize.medium,
                      fontColor: AppColors.black,)),
                    if(data.data2 != null)
                      _icon((!selected) ? Icons.arrow_forward_ios_sharp : Icons
                          .arrow_downward_sharp, context),
                  ],
                )

            ),
          ),
          SizedBox(height: 10,),
          if(data.data2 != null && selected && selectionType == 1)
            Padding(padding: EdgeInsets.symmetric(vertical: 5),
              child: SelectionButton(
                selectionType: 1,
                data: data.data2!.map(
                      (e) =>
                      SelectionButtonData(
                        icon: e.icon,
                        label: e.label,
                        type: e.type,
                        labelEn: e.labelEn,
                        child: e.child,
                      ),
                ).toList(),
                onSelected: (index, value) {
//                  appDataController.setPrinterChild(value.child);
                },
              ),)
        ]);
  }

  Widget _icon(IconData iconData,context) {
    return Icon(
      iconData,
      size: 30,
      color: (!selected)
          ? selectionType==1?AppColors.violet11:AppColors.black
          : selectionType==1?AppColors.violet11:AppColors.white
    );
  }


  Widget _notif(int total,context) {
    return (total <= 0)
        ? Container()
        : Container(
      width: 30,
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor,
        borderRadius: BorderRadius.circular(15),
      ),
      alignment: Alignment.center,
      child: Text(
        (total >= 100) ? "99+" : "$total",
        style: const TextStyle(
          color: Colors.white,
          fontSize: 10,
          fontWeight: FontWeight.w600,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
