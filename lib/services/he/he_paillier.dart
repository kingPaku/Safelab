import 'dart:convert';
import 'dart:typed_data';
import '../paillier.dart' as core; // réutilise l'impl Paillier locale

class PublicKey {
  final BigInt n;
  final BigInt g;
  const PublicKey(this.n, this.g);
}

BigInt _bigIntFromBase64(String b64) {
  final bytes = base64Decode(b64);
  BigInt result = BigInt.zero;
  for (final b in bytes) {
    result = (result << 8) | BigInt.from(b & 0xff);
  }
  return result;
}

String _bigIntToBase64(BigInt number) {
  if (number == BigInt.zero) return base64Encode(Uint8List.fromList([0]));
  String hex = number.toRadixString(16);
  if (hex.length % 2 == 1) hex = '0$hex';
  final int len = hex.length ~/ 2;
  final Uint8List out = Uint8List(len);
  for (int i = 0; i < len; i++) {
    out[i] = int.parse(hex.substring(i * 2, i * 2 + 2), radix: 16);
  }
  return base64Encode(out);
}

String encryptIntToBase64(int value, PublicKey key) {
  final cipherB64 = core.Paillier.encryptToBase64(
    key: core.PaillierPublicKey(n: key.n, g: key.g),
    message: BigInt.from(value),
  );
  return cipherB64;
}

// Somme homomorphique: c_sum = c1 * c2 mod n^2
String mulCipherBase64(String c1b64, String c2b64, BigInt n) {
  final c1 = _bigIntFromBase64(c1b64);
  final c2 = _bigIntFromBase64(c2b64);
  final n2 = n * n;
  final c = (c1 * c2) % n2;
  return _bigIntToBase64(c);
}


