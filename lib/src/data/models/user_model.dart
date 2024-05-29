import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'member_model.dart';

class UserModel {
  final String objectId;
  final String username;
  final String name;
  final bool visible;
  final String sessionToken;
  final double distance;
  final List<MemberModel> members;
  UserModel({
    required this.objectId,
    required this.username,
    required this.name,
    required this.visible,
    required this.sessionToken,
    required this.distance,
    required this.members,
  });

  UserModel copyWith({
    String? objectId,
    String? username,
    String? name,
    bool? visible,
    String? sessionToken,
    double? distance,
    List<MemberModel>? members,
  }) {
    return UserModel(
      objectId: objectId ?? this.objectId,
      username: username ?? this.username,
      name: name ?? this.name,
      visible: visible ?? this.visible,
      sessionToken: sessionToken ?? this.sessionToken,
      distance: distance ?? this.distance,
      members: members ?? this.members,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'objectId': objectId,
      'username': username,
      'name': name,
      'visible': visible,
      'sessionToken': sessionToken,
      'distance': distance,
      'integrantes': members.map((x) => x.toMap()).toList(),
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      objectId: map['objectId'] ?? '',
      username: map['username'] ?? '',
      name: map['name'] ?? '',
      visible: map['visible'] ?? false,
      sessionToken: map['sessionToken'] ?? '',
      distance: (map['distance'] as double?)?.toDouble() ?? 0.0,
      members: (map['integrantes'] as List? ?? []).map((e) => MemberModel.fromMap(e)).toList(),
    );
  }

  String toJson() => json.encode(toMap());

  factory UserModel.fromJson(String source) => UserModel.fromMap(json.decode(source));

  @override
  String toString() {
    return 'UserModel(objectId: $objectId, username: $username, name: $name, visible: $visible, sessionToken: $sessionToken, distance: $distance, members: $members)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is UserModel &&
        other.objectId == objectId &&
        other.username == username &&
        other.name == name &&
        other.visible == visible &&
        other.sessionToken == sessionToken &&
        other.distance == distance &&
        listEquals(other.members, members);
  }

  @override
  int get hashCode {
    return objectId.hashCode ^
        username.hashCode ^
        name.hashCode ^
        visible.hashCode ^
        sessionToken.hashCode ^
        distance.hashCode ^
        members.hashCode;
  }
}
