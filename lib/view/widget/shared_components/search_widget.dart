
import 'package:flutter/material.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';

import 'custom_textfield.dart';

class SearchWidget extends StatelessWidget {
  const SearchWidget({required this.onChanged, Key? key, this.controller,this.width}) : super(key: key);

  final double? width;
  final ValueChanged<String>? onChanged;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [

        Container(
            width: width??size.width /2,
            height: size.height * 0.06,
            alignment: Alignment.center,
            padding: EdgeInsets.symmetric(horizontal: size.width * 0.015),
            margin: EdgeInsets.symmetric(vertical:size.height * 0.005,horizontal: size.width * 0.01 ),
            decoration: BoxDecoration(
              color: AppColors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.white,width: 1),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 5,
                  spreadRadius: 1,
                  offset: Offset(0, 0),
                ),
              ],
            ),
            child:
            ARTextField(
              onChanged: onChanged,
              onTap: () {
              },
              controller: controller,
              hintText: LocaleKeys.search.tr(),
              style:Theme.of(context).textTheme.titleMedium!.copyWith(
                  color: AppColors.grey
              ),
              hintStyle:Theme.of(context).textTheme.titleMedium!.copyWith(
                  color: AppColors.grey
              ),
              textAlign: TextAlign.start,
              enabledInputBorder: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(0),
              ),
              focuseInputBorder: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(0),
              ),
              contentPadding: EdgeInsets.symmetric(
                  vertical: 0, horizontal: 5),
            )),

      ],
    );
  }
  }

