import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/user_profile.dart';

class UserRepo {
  UserRepo();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<UserProfile?> fetchByOrgAndUid({required String orgId, required String uid}) async {
    final DocumentSnapshot<Map<String, dynamic>> snapshot =
        await _db.collection('orgs').doc(orgId).collection('users').doc(uid).get();
    if (!snapshot.exists) return null;
    return UserProfile.fromJson(snapshot.data()!, snapshot.id);
  }
}


