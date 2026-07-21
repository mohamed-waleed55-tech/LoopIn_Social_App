// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
  uid: _stringValue(json['uid']),
  email: _stringValue(json['email']),
  displayName: _stringValue(json['displayName']),
  photoURL: _stringValue(json['photoURL']),
  isOnline: json['isOnline'] as bool?,
  lastSeen: _dateTimeFromFirestore(json['lastSeen']),
  createdAt: _dateTimeFromFirestore(json['createdAt']),
  phoneNumber: _stringValue(json['phoneNumber']),
);

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
  'uid': instance.uid,
  'email': instance.email,
  'displayName': instance.displayName,
  'photoURL': instance.photoURL,
  'isOnline': instance.isOnline,
  'lastSeen': _dateTimeToFirestore(instance.lastSeen),
  'createdAt': _dateTimeToFirestore(instance.createdAt),
  'phoneNumber': instance.phoneNumber,
};
