import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SessionService {
  SessionService();

  String _orgId = '';
  String _uid = '';
  List<String> _roles = const <String>[];
  List<String> _labs = const <String>[];
  bool _mustChangePassword = false;

  String get orgId => _orgId;
  String get uid => _uid;
  List<String> get roles => _roles;
  List<String> get labs => _labs;
  bool get mustChangePassword => _mustChangePassword;

  bool get isLabTech => _roles.contains('lab_tech');
  bool get isAdmin => _roles.contains('admin');
  bool get isResearcher => _roles.contains('researcher');

  Future<void> load() async {
    final User? user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      _orgId = '';
      _uid = '';
      _roles = const <String>[];
      _labs = const <String>[];
      return;
    }
    _uid = user.uid;

    // Cherche le document profil utilisateur par collectionGroup.
    final QuerySnapshot<Map<String, dynamic>> byUid = await FirebaseFirestore
        .instance
        .collectionGroup('users')
        .where('uid', isEqualTo: _uid)
        .limit(1)
        .get();
    DocumentSnapshot<Map<String, dynamic>>? doc;
    if (byUid.docs.isNotEmpty) {
      doc = byUid.docs.first;
    } else {
      final QuerySnapshot<Map<String, dynamic>> byEmail = await FirebaseFirestore
          .instance
          .collectionGroup('users')
          .where('email', isEqualTo: user.email ?? '')
          .limit(1)
          .get();
      if (byEmail.docs.isNotEmpty) doc = byEmail.docs.first;
    }
    if (doc == null) return;

    final data = doc.data() ?? <String, dynamic>{};
    _orgId = (data['orgId'] as String?) ?? '';
    _roles = List<String>.from((data['roles'] as List<dynamic>? ?? const <dynamic>[]).map((e) => e.toString()));
    _labs = List<String>.from((data['labs'] as List<dynamic>? ?? const <dynamic>[]).map((e) => e.toString()));
    _mustChangePassword = (data['mustChangePassword'] as bool?) ?? false;
  }
}


