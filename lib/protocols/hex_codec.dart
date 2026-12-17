import 'dart:typed_data';

class HexCodec {
  static Uint8List parse(String input) {
    final cleaned = input
        .replaceAll('0x', '')
        .replaceAll(RegExp(r'[^0-9A-Fa-f]'), '');
    if (cleaned.isEmpty) return Uint8List(0);
    if (cleaned.length.isOdd) {
      throw const FormatException('Jumlah digit HEX harus genap.');
    }
    final out = <int>[];
    for (var i = 0; i < cleaned.length; i += 2) {
      out.add(int.parse(cleaned.substring(i, i + 2), radix: 16));
    }
    return Uint8List.fromList(out);
  }

  static String format(Uint8List bytes) {
    return bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join(' ').toUpperCase();
  }
}
