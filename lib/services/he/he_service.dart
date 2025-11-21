import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'he_paillier.dart';

class HeService {
  HeService();

  Future<PublicKey> fetchOrgPublicKey(String orgId) async {
    final snap = await FirebaseFirestore.instance
        .doc('orgs/$orgId/he/paillier_public')
        .get();
    if (!snap.exists) {
      throw Exception('Clé publique introuvable');
    }
    final data = snap.data() as Map<String, dynamic>;
    final String nB64 = (data['n'] as String);
    final String gB64 = (data['g'] as String);
    // Les valeurs sont en base64: décoder vers BigInt
    BigInt _fromB64(String b64) {
      final List<int> list = base64Decode(b64);
      BigInt r = BigInt.zero;
      for (final b in list) {
        r = (r << 8) | BigInt.from(b & 0xff);
      }
      return r;
    }

    return PublicKey(_fromB64(nB64), _fromB64(gB64));
  }

  Future<String> encryptCount(int value, String orgId) async {
    final pub = await fetchOrgPublicKey(orgId);
    return encryptIntToBase64(value, pub);
  }
}


