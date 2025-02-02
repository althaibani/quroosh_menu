import 'package:flutter_esc_pos_network/flutter_esc_pos_network.dart';

import '../../view/widget/shared_components/toast_widget.dart';


class WifiPrinter{
  static Future<void> testPrinter(String printerIp, List<int> bytes,context) async {
    final printer = PrinterNetworkManager(printerIp);
    PosPrintResult connect = await printer.connect();
    if (connect == PosPrintResult.success) {
      PosPrintResult printing = await printer.printTicket(bytes);
      if(printing.msg.toString()=='Success'){
        await printer.disconnect();
      }else{
        ToastWidget.getToastModel(printing.msg.toString(),context);
      }
    } else {
      ToastWidget.getToastModel("لا يمكن الاتباط بالوايفاي",context);
    }
  }
}

