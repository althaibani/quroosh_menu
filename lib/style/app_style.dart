import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {

  // Kiosk Theme Colors
  static const primary = Color(0xFF007BFF);
  static const backgroundLight = Color(0xFFFFFFFF);
  static const sectionLight = Color(0xFFF5F5F5);
  static const textLight = Color(0xFF000000);

  //Primary Colors
  // final  Color purpleColor = const Color(0xff9A3CAD);
  // static const purpleColor =  Color(0xff10A9F4);
  static const purpleColor =  Color(0xff23211d);
  static const purpleColor1 =  Color(0xff3E3833);
  static const purpleColor2 =  Color(0xff7d6a4d);
  static const purpleColor3 =  Color(0xff23211d);
  static const secondlyColor =  Color(0xffED8A1D);
  static const greenColor1 =  Color(0xff3BA555);
  static const greenColor =  Color(0xff3B9E3F);
  static const yellowN4 = Color(0xffE57541);
  static const yellow1 = Color(0xffFF8800);
  static const yellow =  Color(0xffffb41b);
  static const yellowN1 = Color(0xffFFCB6E);
  static const yellowN2 = Color(0xffFFE1AF);
  static const yellowN3 = Color(0xffFFFAED);
  static const chatColor = Color(0xffffe1af);

  //Secondary Colors
  static const violet11 = Color(0xff812993);
  static const violet1 = Color(0xff3D0671);
  static const violet =  Color(0xff8c17ff);
  static const violetN1 = Color(0xffBA8DFE);
  static const violetN2 = Color(0xffD5C6FF);
  static const violetN3 = Color(0xffEDE9FF);

  //Grey Scales
  static const grey11 = Color(0xffF4F4F4);
  static const grey1 = Color(0xff78738A);
  static const grey = Color(0xff9088A0);
  static const greyN1 = Color(0xffA49DB2);
  static const greyN2 = Color(0xffB9B1C4);
  static const greyN3 =  Color(0xffCFC8D5);
  static const greyN4 = Color(0xffE3DCE7);
  static const greyN7 = Color(0xfff5f5f5);
  static const greyN5 = Color(0xffF6F3F8);
  static const greyN6 = Color(0xfff6f6f6);


  //Sand Scales
  static const sand1 = Color(0xffAB816E);
  static const sand = Color(0xffD6A08F);
  static const sandN1 = Color(0xffDEB1A7);
  static const sandN2 = Color(0xffE5C3BB);
  static const sandN3 = Color(0xffEFD7CF);
  static const sandN4 = Color(0xffF6E9E3);
  static const sandN5 = Color(0xffFBF7F5);

  //Complementary Colors
  static const red1 = Color(0xffC70015);
  static const red = Color(0xffFF3E45);
  static const redN1 = Color(0xffFFB9A4);
  static const redN3 = Color(0xffF57061);
  static const blueN2 = Color(0xff0E69F3);
  static const blue1 = Color(0xff073E8B);
  static const blue = Color(0xff0079D3);
  static const blueN1 = Color(0xff00ACFF);
  static const blueSky = Color(0xfff3f7f8);
  static const teal1 = Color(0xff007F7A);
  static const teal = Color(0xff00D4D3);
  static const tealN1 = Color(0xffA4F3F3);
  static const black =  Color(0xff1D093C);
  static const blackPrint =  Colors.black;
  static const green =  Color(0xff00D847);
  static const white =  Color(0xffffffff);
  static const whiteApp =  Color(0xffececec);
  static const randomP5 =  Color(0xffAD267A);
  static const randomP6 =  Color(0xffC94042);
  static const whiteBackground =  Color(0xfff5f5f5);
  static const Color cardBgColor = Color(0xff363636);
  static const Color cardBgLightColor = Color(0xff999999);
  static const Color colorB58D67 = Color(0xffB58D67);
  static const Color colorE5D1B2 = Color(0xffE5D1B2);
  static const Color colorF9EED2 = Color(0xffF9EED2);
  static const Color colorEFEFED = Color(0xffEFEFED);
//padding
  static const hNewsfeedPadding = 69.0;
  static const vNewsfeedPadding = 20.0;
  static const allowedFileExtension =  ['doc', 'docx', 'xls','xlsx','pptx','ppsx','csv','pdf','txt','epub'];
  static const allowedMediaExtension =  ['jpg', 'jpeg', 'jpe','jfif','tif','tiff','png','bmp','dib','mp4','mov','gif'];
  static const allowedImagesExtension =  ['jpg', 'jpeg','png','gif'];

//network
  static const baseURL = "https://cpe-soft.com/admin/api/";

  static bool orientation(BuildContext context){
    return MediaQuery.of(context).orientation == Orientation.landscape;
  }

  static Gradient appGradient() {
    return  LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      colors: [
        purpleColor1,
        purpleColor2,
      ],
    );
  }
  static Gradient appGradientWhite() {
    return  LinearGradient(
      begin: Alignment.topRight,
      end: Alignment.bottomLeft,
      colors: [
        Colors.white,
        Colors.white,
        Colors.white,
      ],
    );
  }
  static Gradient appGradientGr() {
    return  LinearGradient(
      begin: Alignment.topRight,
      end: Alignment.bottomLeft,
      colors: [
        Colors.blueGrey,
        Colors.blueGrey,
        Colors.blueGrey,
      ],
    );
  }
  static Gradient settingGradient() {
    return  const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomLeft,
      colors: [
        Colors.blue, Colors.purple
      ],
    );
  }
}

enum PCurriculum {
  eyo,
  coel,
  dm
}

enum PStyle {
  primary,
  secondary,
  tertiary,
  link
}

TextStyle getStyle({required Color color,required double fontSize,FontWeight fontWeight=FontWeight.w700}){
  return GoogleFonts.notoKufiArabic(
      color: color,
      fontWeight: fontWeight,
      fontSize: fontSize);
}
