String money(int value) {
  final digits = value.abs().toString();
  final out = StringBuffer(value < 0 ? '-' : '');
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) out.write(' ');
    out.write(digits[i]);
  }
  return '$out FCFA';
}

String _two(int n) => n.toString().padLeft(2, '0');

/// Format de stockage des dates de période : AAAA-MM-JJ.
String isoDate(DateTime d) => '${d.year}-${_two(d.month)}-${_two(d.day)}';

String frDate(String iso) => iso.split('-').reversed.join('/');

int toSeconds(DateTime d) => d.millisecondsSinceEpoch ~/ 1000;

int nowSeconds() => toSeconds(DateTime.now());

String frDateTime(int seconds) {
  final d = DateTime.fromMillisecondsSinceEpoch(seconds * 1000);
  return '${frDate(isoDate(d))} à ${_two(d.hour)}:${_two(d.minute)}';
}
