import 'package:flutter_test/flutter_test.dart';
import 'package:safelab/services/crypto_util.dart';

void main() {
  test('AES-GCM chiffre et dechiffre un texte', () {
    final key = CryptoUtil.deriveKey('secret-org');
    final ciphertext = CryptoUtil.encryptAesGcm('bonjour', key);

    expect(ciphertext['algo'], 'AES-GCM');
    expect(ciphertext['nonce'], isNotEmpty);
    expect(ciphertext['data'], isNotEmpty);
    expect(CryptoUtil.decryptAesGcm(ciphertext, key), 'bonjour');
  });

  test('deriveKey est deterministe et produit 32 octets', () {
    final keyA = CryptoUtil.deriveKey('secret-org');
    final keyB = CryptoUtil.deriveKey('secret-org');

    expect(keyA, keyB);
    expect(keyA, hasLength(32));
  });
}
