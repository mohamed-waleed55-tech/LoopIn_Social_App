import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:loop_in/features/auth/domain/entity/user_entity.dart';

part 'user_model.g.dart';

// 🔹 تحويل آمن للقيم النصية (سواء جاءت int أو double أو String)
String? _stringValue(dynamic value) => value?.toString();

// 🔹 تحويل آمن للتوارخ (يتعامل مع Timestamp الخاص بـ Firestore أو String أو int)
DateTime? _dateTimeFromFirestore(dynamic value) {
  if (value == null) return null;
  if (value is Timestamp) return value.toDate();
  if (value is String) return DateTime.tryParse(value);
  if (value is int) return DateTime.fromMillisecondsSinceEpoch(value);
  return null;
}

dynamic _dateTimeToFirestore(DateTime? date) {
  return date != null ? Timestamp.fromDate(date) : null;
}

@JsonSerializable()
class UserModel {
  @JsonKey(fromJson: _stringValue)
  final String? uid;

  @JsonKey(fromJson: _stringValue)
  final String? email;

  @JsonKey(fromJson: _stringValue)
  final String? displayName;

  @JsonKey(fromJson: _stringValue)
  final String? photoURL;

  final bool? isOnline;

  // 🔹 تطبيق التحويل الآمن للتواريخ
  @JsonKey(fromJson: _dateTimeFromFirestore, toJson: _dateTimeToFirestore)
  final DateTime? lastSeen;

  @JsonKey(fromJson: _dateTimeFromFirestore, toJson: _dateTimeToFirestore)
  final DateTime? createdAt;

  @JsonKey(fromJson: _stringValue)
  final String? phoneNumber;

  const UserModel({
    this.uid,
    this.email,
    this.displayName,
    this.photoURL,
    this.isOnline,
    this.lastSeen,
    this.createdAt,
    this.phoneNumber,
  });

  UserEntity toEntity() {
    return UserEntity(
      uid: uid,
      email: email,
      displayName: displayName,
      photoURL: photoURL,
      isOnline: isOnline,
      lastSeen: lastSeen,
      createdAt: createdAt,
      phoneNumber: phoneNumber,
    );
  }

  factory UserModel.fromEntity(UserEntity entity) {
    return UserModel(
      uid: entity.uid,
      email: entity.email,
      displayName: entity.displayName,
      photoURL: entity.photoURL,
      isOnline: entity.isOnline,
      lastSeen: entity.lastSeen,
      createdAt: entity.createdAt,
      phoneNumber: entity.phoneNumber,
    );
  }

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);
  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}