
import 'dart:io';
import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';

class customImageWidget extends StatelessWidget {
  const customImageWidget({required this.image, Key? key, this.colors,this.imageType=1,this.fit=BoxFit.contain,
    required this.width,this.colorBlendMode, required this.height, required this.type,required this.radius}) : super(key: key);

  final String image;
  final double width;
  final double height;
  final Color? colors;
  final BlendMode? colorBlendMode;
  final double radius;
  final int type;
  final int imageType;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return type==1?SizedBox(
        width: width,
        height: height,
        child: ClipRRect(

            borderRadius: BorderRadius.circular(radius),
            child:
            image == "" || image == "null" ?
            imageSizedBox(context): CachedNetworkImage(
              placeholder: (context, url) => imageSizedBox(context),
              errorWidget: (context, url, error) => imageSizedBox(context),
              imageUrl: image,
              color: colors,
              useOldImageOnUrlChange: true,
              httpHeaders: const {
                'Access-Control-Allow-Origin': '*',
              },
              colorBlendMode: colorBlendMode,
              fit: fit,
            ),)):
    SizedBox(
        width: width,
        height: height,
        child: ClipRRect(
            borderRadius: imageType==1?BorderRadius.circular(radius):imageType==2?BorderRadius.only(
              topLeft: Radius.circular(radius),
              topRight: Radius.circular(radius),
            ):BorderRadius.only(
              topRight: Radius.circular(radius),
              bottomRight: Radius.circular(radius),
            ),
            child: colors!=null?Image.asset(image,
              fit: fit,
              color: colors,
              width:width,
              height:height,):Image.asset(image,
              fit: fit,
              width:width,
              height:height,)));

  }
  Widget imageSizedBox(context){
    return const Icon(
      Icons.person_2_outlined,
      color: Colors.white,
      size: 50,
    );
  }
}
class productsImageWidget extends StatelessWidget {
  const productsImageWidget({required this.image, Key? key,this.fit=BoxFit.contain,this.imageType=1,
    required this.width, required this.height, required this.radius,this.type=1}) : super(key: key);
  final String image;
  final double width;
  final double height;
  final double radius;
  final int imageType;
  final BoxFit fit;
  final int type;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
        width: width,
        height: height,
        child: ClipRRect(
            borderRadius: imageType==1?BorderRadius.circular(radius):imageType==2?BorderRadius.only(
              topLeft: Radius.circular(radius),
              topRight: Radius.circular(radius),
            ):BorderRadius.only(
              topRight: Radius.circular(radius),
              bottomRight: Radius.circular(radius),
            ),
            child: image == "" || image ==
                "null" || image == 'https://cpe-soft.com/assets/uploads/' || image == null ?
            imageSizedBox(): CachedNetworkImage(
              placeholder: (context, url) => imageSizedBox(),
              errorWidget: (context, url, error) => imageSizedBox(),
              imageUrl: image,
              useOldImageOnUrlChange: true,
              httpHeaders: const {
                'Access-Control-Allow-Origin': '*',
              },
              fit: fit,
            )
        )
    );

  }
  Widget imageSizedBox(){
    return  Icon(
      Icons.image_not_supported_outlined,
    size: height,
    );
  }
}
