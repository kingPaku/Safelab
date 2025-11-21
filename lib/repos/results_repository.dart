import 'package:cloud_firestore/cloud_firestore.dart';

class ResultsRepository {
  ResultsRepository();

  Future<void> submitResearchEncrypted({
    required String orgId,
    required String uid,
    String? researcherId,
    String? labId,
    required Map<String, dynamic> meta,
    required String encCountBase64,
  }) async {
    final CollectionReference<Map<String, dynamic>> col = FirebaseFirestore
        .instance
        .collection('orgs')
        .doc(orgId)
        .collection('research_submissions');

    await col.add(<String, dynamic>{
      'uid': uid,
      'researcherId': researcherId,
      'orgId': orgId,
      if (labId != null) 'labId': labId,
      'meta': meta,
      'encPayload': <String, dynamic>{
        'encCount': encCountBase64,
        'algo': 'paillier',
        'version': '1',
      },
      'status': 'pending',
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }
}


