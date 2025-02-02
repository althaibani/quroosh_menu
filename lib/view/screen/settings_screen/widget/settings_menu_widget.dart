
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import '../../../../model/selection_button_data.dart';
import '../../../widget/dialog/dailog_attention.dart';


class SettingMenuWidget extends StatelessWidget {
  const SettingMenuWidget({ Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
    AppDataController appDataController=Provider.of(context);
    return Container(
      decoration: BoxDecoration(
        color: AppColors.purpleColor1,
      ),
      height: size.height*0.88,
      child: Column(
        children: [
          Expanded(flex: 9,
            child: SingleChildScrollView(
              controller: ScrollController(),
              child: Column(
                children: [
                  const SizedBox(height: 10 ),
                  SettingMenuItem(
                    selectionType: 1,
                    data: dataMenuSetting,
                    onSelected: (index, value) async{
                      appDataController.setSettingChild(value.child);
                    },),
                  const SizedBox(height: 10 * 2),
                ],
              ),
            ),
          ),
          Expanded(flex: 1,child: Container(
            decoration: BoxDecoration(
              color: AppColors.purpleColor3,
            ),
            height: size.height*0.1,
            child: InkWell(
              onTap: ()async{
                UserLoginController userLoginController = UserLoginController();
                  if(await userLoginController.verifyDataUpload()){
                  ToastWidget.getToastModel(LocaleKeys.Please_sync_data_before_logging_out.tr(),context);
                }else{
                  dialogLogout(context,appDataController);
                }
              },
              borderRadius: BorderRadius.circular(20),
              child: Padding(
                  padding: EdgeInsets.all(15),
                  child:
                  Row(
                    children: [
                      Icon(
                          Icons.logout_outlined,
                          size: 25,
                          color:AppColors.white
                      ),
                      SizedBox(width: 10 / 2),
                      Expanded(child: ARText(title:LocaleKeys.log_out.tr() ,
                        size: PSize.medium,fontColor:AppColors.white ,)),
                    ],
                  )
              ),
            ),
          )),

        ],
      ),
    );
  }
}
class SettingMenuItem extends StatefulWidget {
  const SettingMenuItem({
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
  State<SettingMenuItem> createState() => settingMenuItem();
}

class settingMenuItem extends State<SettingMenuItem> {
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
    Size size=MediaQuery.of(context).size;
    bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;

    return InkWell(
        onTap: onPressed,
        child: Stack(
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 10),
              height: selected?isOrientation?size.height*0.2:size.height*0.15:isOrientation?size.height*0.17:size.height*0.12,
              width: size.width,
              child: Column(
                children: [
                  Expanded(flex:7,child: Padding(
                    padding: EdgeInsets.all(20),
                    child: Icon(
                        data.icon,
                      size: 45,
                      color: AppColors.white,
                    ))),
                  Expanded(flex:2,child:ARText(title: context.locale.toString()=="ar_EG"?data.label.toString():data.labelEn.toString(),
                    size: PSize.medium,
                    maxLines:2,
                    fontColor: AppColors.white,
                  )),
                ],
              ),
            ),
            Positioned(
                left: 0,
                child: selected? customDivider(height:isOrientation?size.height*0.2:size.height*0.15,):Container())
          ],
        )
    );
  }


}
customDivider({required double height}){
  return SizedBox(
    height: height,
    width: 20,
    child:Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(flex: 1,child:SizedBox(
            width: 3,
            child: Container(
              decoration: BoxDecoration(
                  color: AppColors.secondlyColor
              ),
            )
        )),
        customImageWidget(image: 'assets/app_icons/play.png',type: 2,radius: 0,
          width: 30,height: 30,colors: AppColors.secondlyColor,),
        Expanded(flex: 1,child:SizedBox(
            width: 3,
            child: Container(
              decoration: BoxDecoration(
                  color: AppColors.secondlyColor
              ),
            )
        )),

      ],
    ),
  );
}
