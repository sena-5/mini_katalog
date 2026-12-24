/// Fiyatı Türk lirası biçiminde yazar: 34999 -> "34.999 ₺".
String formatPrice(double value) {
  final whole = value.round().toString();
  final buffer = StringBuffer();
  for (var i = 0; i < whole.length; i++) {
    final remaining = whole.length - i;
    buffer.write(whole[i]);
    if (remaining > 1 && remaining % 3 == 1) buffer.write('.');
  }
  return '$buffer ₺';
}
