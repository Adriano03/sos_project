import 'dart:convert';

class MemberModel {
  final String type;
  final int amount;
  MemberModel({
    required this.type,
    required this.amount,
  });

  MemberModel copyWith({
    String? type,
    int? amount,
  }) {
    return MemberModel(
      type: type ?? this.type,
      amount: amount ?? this.amount,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'tipo': type,
      'quantidade': amount,
    };
  }

  factory MemberModel.fromMap(Map<String, dynamic> map) {
    return MemberModel(
      type: map['tipo'] ?? '',
      amount: map['quantidade']?.toInt() ?? 0,
    );
  }

  String toJson() => json.encode(toMap());

  factory MemberModel.fromJson(String source) => MemberModel.fromMap(json.decode(source));
}
