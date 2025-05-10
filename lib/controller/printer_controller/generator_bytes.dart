import 'dart:async';
import 'package:image/image.dart' as img;
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:esc_pos_utils/esc_pos_utils.dart';


class GeneratorBytes {
  static Future<List<int>> getGraphicsTicket(Uint8List byte,
      int paperSize) async {
    List<int> bytes = [];
    final generator = Generator(
        paperSize == 80 ? PaperSize.mm80 : PaperSize.mm58,
        await CapabilityProfile.load());
    final Uint8List bytess = byte.buffer.asUint8List();
    final img.Image image = img.decodeImage(bytess)!;
    bytes += generator.image(image);
    bytes += generator.drawer();
    bytes += generator.cut();
    return bytes;
  }
}
