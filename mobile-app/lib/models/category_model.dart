import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class CategoryModel extends Equatable {
  final String id;
  final String name;
  final String colorHex;
  final String? iconName;
  final bool isDefault;
  final int reminderCount;
  final DateTime createdAt;

  const CategoryModel({
    required this.id,
    required this.name,
    required this.colorHex,
    this.iconName,
    this.isDefault = false,
    this.reminderCount = 0,
    required this.createdAt,
  });

  Color get color => Color(int.parse(colorHex.replaceFirst('#', '0xFF')));

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] as String,
      name: json['name'] as String,
      colorHex: json['colorHex'] as String,
      iconName: json['iconName'] as String?,
      isDefault: json['isDefault'] as bool? ?? false,
      reminderCount: json['reminderCount'] as int? ?? 0,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'colorHex': colorHex,
      'iconName': iconName,
      'isDefault': isDefault,
      'reminderCount': reminderCount,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  CategoryModel copyWith({
    String? id,
    String? name,
    String? colorHex,
    String? iconName,
    bool? isDefault,
    int? reminderCount,
    DateTime? createdAt,
  }) {
    return CategoryModel(
      id: id ?? this.id,
      name: name ?? this.name,
      colorHex: colorHex ?? this.colorHex,
      iconName: iconName ?? this.iconName,
      isDefault: isDefault ?? this.isDefault,
      reminderCount: reminderCount ?? this.reminderCount,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        colorHex,
        iconName,
        isDefault,
        reminderCount,
        createdAt,
      ];

  // Default categories
  static List<CategoryModel> get defaults => [
        CategoryModel(
          id: 'work',
          name: 'Work',
          colorHex: '#2196F3',
          iconName: 'work',
          isDefault: true,
          createdAt: DateTime.now(),
        ),
        CategoryModel(
          id: 'personal',
          name: 'Personal',
          colorHex: '#4CAF50',
          iconName: 'person',
          isDefault: true,
          createdAt: DateTime.now(),
        ),
        CategoryModel(
          id: 'health',
          name: 'Health',
          colorHex: '#E91E63',
          iconName: 'favorite',
          isDefault: true,
          createdAt: DateTime.now(),
        ),
      ];
}
