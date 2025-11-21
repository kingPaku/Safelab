class UserProfile {
  final String uid;
  final String email;
  final String orgId;
  final List<String> roles;
  final bool mustChangePassword;

  const UserProfile({
    required this.uid,
    required this.email,
    required this.orgId,
    required this.roles,
    required this.mustChangePassword,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json, String id) {
    return UserProfile(
      uid: id,
      email: (json['email'] as String?) ?? '',
      orgId: (json['orgId'] as String?) ?? '',
      roles: List<String>.from((json['roles'] as List<dynamic>?) ?? const <String>[]),
      mustChangePassword: (json['mustChangePassword'] as bool?) ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'email': email,
      'orgId': orgId,
      'roles': roles,
      'mustChangePassword': mustChangePassword,
    };
  }
}


