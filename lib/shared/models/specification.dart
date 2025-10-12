import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'specification.g.dart';

/// Specification item for invoice
@HiveType(typeId: 15)
@JsonSerializable()
class Specification {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final DateTime createdAt;

  const Specification({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
  });

  factory Specification.fromJson(Map<String, dynamic> json) =>
      _$SpecificationFromJson(json);

  Map<String, dynamic> toJson() => _$SpecificationToJson(this);

  Specification copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? createdAt,
  }) {
    return Specification(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Specification &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}

