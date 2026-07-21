class UserEntity {
  final String? uid;
  final String? email;
  final String? displayName;
  final String? photoURL;
  final bool? isOnline;
  final DateTime? lastSeen;
  final DateTime? createdAt;
  final String? phoneNumber;

  UserEntity({
    required this.uid,
    required this.email,
    required this.displayName,
    required this.photoURL,
    required this.isOnline,
    required this.lastSeen,
    required this.createdAt,
    required this.phoneNumber,
  });
}