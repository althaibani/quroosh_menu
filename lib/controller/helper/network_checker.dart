import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:ready_extensions_dart/ready_extensions_dart.dart';

abstract class NetworkChecker {
  Future<bool> get isConnected;
}

class NetworkCheckerImplement implements NetworkChecker {

  @override
  Future<bool> get isConnected => InternetConnectionChecker().hasConnection;


  Future<String> getLocalIPAddress() async {
    String? wifiIP;
    try{
      final info = NetworkInfo();
      wifiIP = await info.getWifiIP();
      if (wifiIP!=null) {
        print('$wifiIP wifiIP');
        return wifiIP.arabicToEnglishNumbers();
      } else {
        wifiIP='';
        print('No network connection');
      }
    }catch(e){
      print(e);
     bool v= await NetworkCheckerImplement().isConnected;
      if(v){
        wifiIP='afadf';
      }else{
        wifiIP='';
      }
    }
    return wifiIP.arabicToEnglishNumbers();
  }
}

