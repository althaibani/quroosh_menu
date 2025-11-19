import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:network_info_plus/network_info_plus.dart';

import 'arabic_english_numbers.dart';

abstract class NetworkChecker {
  Future<bool> get isConnected;
}

class NetworkCheckerImplement implements NetworkChecker {

  @override
  Future<bool> get isConnected => InternetConnectionChecker().hasConnection;


  Future<String> getLocalIPAddress() async {
    String? wifiIP;
    try {
      final info = NetworkInfo();
      wifiIP = await info.getWifiIP();

      if (wifiIP != null) {
        print('$wifiIP wifiIP');
        return wifiIP.toEnglishNumbers(); // <— التغيير هنا
      } else {
        print('No network connection');
        wifiIP = '';
      }
    } catch (e) {
      print(e);
      wifiIP = '';
    }

    return wifiIP.toEnglishNumbers(); // <— التغيير هنا
  }
}

