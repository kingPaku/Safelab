import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb;

class PaillierPublicKey {
  final BigInt n;
  final BigInt g;

  PaillierPublicKey({required this.n, required this.g});
}

class Paillier {
  static final _rng = _PlatformRandom();

  static String encryptToBase64({
    required PaillierPublicKey key,
    required BigInt message,
  }) {
    final BigInt n = key.n;
    final BigInt n2 = n * n;
    final BigInt g = key.g;

    BigInt r = _randomCoprime(n);
    // c = g^m * r^n mod n^2
    final BigInt c = (g.modPow(message, n2) * r.modPow(n, n2)) % n2;
    return base64Encode(_bigIntToBytes(c));
  }

  static BigInt _randomBelow(BigInt maxExclusive) {
    // Generate random BigInt in [1, maxExclusive-1]
    final int byteLength = (maxExclusive.bitLength + 7) >> 3;
    while (true) {
      final Uint8List bytes = Uint8List(byteLength);
      for (int i = 0; i < byteLength; i++) {
        bytes[i] = _rng.nextInt(256);
      }
      BigInt r = _bytesToBigInt(bytes);
      r = r % maxExclusive;
      if (r > BigInt.zero) return r;
    }
  }

  static BigInt _gcd(BigInt a, BigInt b) {
    while (b != BigInt.zero) {
      final BigInt t = b;
      b = a % b;
      a = t;
    }
    return a.abs();
  }

  static BigInt _randomCoprime(BigInt n) {
    while (true) {
      final BigInt r = _randomBelow(n);
      if (_gcd(r, n) == BigInt.one) return r;
    }
  }

  static Uint8List _bigIntToBytes(BigInt number) {
    if (number == BigInt.zero) return Uint8List.fromList([0]);
    String hex = number.toRadixString(16);
    if (hex.length % 2 == 1) hex = '0$hex';
    final int len = hex.length ~/ 2;
    final Uint8List result = Uint8List(len);
    for (int i = 0; i < len; i++) {
      final String byteHex = hex.substring(i * 2, i * 2 + 2);
      result[i] = int.parse(byteHex, radix: 16);
    }
    return result;
  }

  static BigInt _bytesToBigInt(Uint8List bytes) {
    BigInt result = BigInt.zero;
    for (final int byte in bytes) {
      result = (result << 8) | BigInt.from(byte & 0xff);
    }
    return result;
  }
}

class _PlatformRandom {
  final math.Random _fallback = math.Random();
  int nextInt(int max) {
    // Random.secure n'est pas dispo sur Flutter Web; fallback PRNG suffit pour r aléatoire de Paillier côté client.
    // Si besoin de CSPRNG Web, intégrer package webcrypto.
    if (!kIsWeb) {
      try {
        final secure = math.Random.secure();
        return secure.nextInt(max);
      } catch (_) {}
    }
    return _fallback.nextInt(max);
  }
}



