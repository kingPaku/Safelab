import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:pointycastle/export.dart';

class CryptoUtil {
  static Map<String, dynamic> encryptAesGcm(String plaintext, List<int> keyBytes) {
    final secureRandom = Random.secure();
    final nonceBytes = List<int>.generate(12, (_) => secureRandom.nextInt(256));

    final cipher = GCMBlockCipher(AESEngine());
    cipher.init(
      true,
      AEADParameters(
        KeyParameter(Uint8List.fromList(keyBytes)),
        128,
        Uint8List.fromList(nonceBytes),
        Uint8List(0),
      ),
    );

    final inputBytes = Uint8List.fromList(utf8.encode(plaintext));
    final encryptedBytes = cipher.process(inputBytes);

    return <String, dynamic>{
      'algo': 'AES-GCM',
      'nonce': base64Encode(nonceBytes),
      'data': base64Encode(encryptedBytes),
    };
  }

  static String decryptAesGcm(Map<String, dynamic> ciphertext, List<int> keyBytes) {
    final nonceBytes = base64Decode(ciphertext['nonce'] as String);
    final dataBytes = base64Decode(ciphertext['data'] as String);

    final cipher = GCMBlockCipher(AESEngine());
    cipher.init(
      false,
      AEADParameters(
        KeyParameter(Uint8List.fromList(keyBytes)),
        128,
        Uint8List.fromList(nonceBytes),
        Uint8List(0),
      ),
    );

    final decryptedBytes = cipher.process(Uint8List.fromList(dataBytes));
    return utf8.decode(decryptedBytes);
  }

  /// Démo: dérive une clé 32 octets à partir d'un secret d'organisation.
  /// Remplacez par une gestion de clés sécurisée (KMS / Secret Manager).
  static List<int> deriveKey(String orgSecret) {
    final hashBytes = sha256.convert(utf8.encode(orgSecret)).bytes;
    return hashBytes; // 32 bytes
  }
}


