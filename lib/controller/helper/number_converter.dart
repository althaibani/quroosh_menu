
 import 'dart:math';

class NumberConverter {

  static String convertPrice(var number) {
   return number!=""&&number!=null?double.parse(number.toString()).toStringAsFixed(2):"";
  }
  static String convertPriceZero(var number) {
   return number!=""&&number!=null&&number!=0?double.parse(number.toString()).abs().toStringAsFixed(2):"0.00";
  }
  static String convertPriceZeroOne(var number) {
   return number!=""&&number!=null&&number!=0?double.parse(number.toString()).abs().toStringAsFixed(1):"0.0";
  }
  static double convertPriceDouble(var number) {
    return number!=""&&number!=null&&number!=0?double.parse(double.parse(number.toString()).toStringAsFixed(2)):0.00;
  }
  static double convertPriceDoubleServer(var number) {
    return number!=""&&number!=null&&number!=0?double.parse(double.parse(number.toString()).toStringAsFixed(4)):0.0000;
  }
  static double convertPriceRate(var number) {
    return number!=""&&number!=null&&number!=0?double.parse(double.parse(number.toString()).toStringAsFixed(0)):0;
  }

  static double convertPriceDoublePost(var number) {
   return number!=""&&number!=null&&number!=0?double.parse(double.parse(number.toString()).abs().toStringAsFixed(2)):0.00;
  }
  static double convertPriceDoublePost3(var number) {
    try{
      return number!=""&&number!=null&&number!=0?
      double.parse(double.parse(number.toString()).toStringAsFixed(2)):0;
    }catch(e){
      return 0;
    }
  }

  static String genUuid() {
    var random = Random();
    var randomNumber = random.nextInt(99999999).toString().padLeft(6, '0');
    return randomNumber;
  }
  static String gen3Number() {
    final random = Random();
    final randomNumber = random.nextInt(900) + 100;
    return randomNumber.toString().padLeft(3, '0');
  }
  static String getPrice(var number,var decimal) {
    int decimals=int.parse(number!=""&&number!=null&&number!=0?decimal.toString():"2");
    return number!=""&&number!=null&&number!=0?
    double.parse(number.toString()).abs().toStringAsFixed(decimals):"0.00";
  }

}