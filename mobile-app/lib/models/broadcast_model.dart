import 'package:equatable/equatable.dart';

class BroadcastModel extends Equatable {
  final String id;
  final String title;
  final String message;
  final String? imageUrl;
  final String? linkUrl;
  final bool openInApp;
  final String? soundName;
  final DateTime scheduledAt;
  final DateTime? sentAt;
  final int totalUsers;
  final int deliveredCount;
  final int failedCount;
  final bool isRead;
  final DateTime? readAt;
  final DateTime createdAt;

  const BroadcastModel({
    required this.id,
    required this.title,
    required this.message,
    this.imageUrl,
    this.linkUrl,
    this.openInApp = false,
    this.soundName,
    required this.scheduledAt,
    this.sentAt,
    this.totalUsers = 0,
    this.deliveredCount = 0,
    this.failedCount = 0,
    this.isRead = false,
    this.readAt,
    required this.createdAt,
  });

  factory BroadcastModel.fromJson(Map<String, dynamic> json) {
    return BroadcastModel(
      id: json['id'] as String,
      title: json['title'] as String,
      message: json['message'] as String,
      imageUrl: json['imageUrl'] as String?,
      linkUrl: json['linkUrl'] as String?,
      openInApp: json['openInApp'] as bool? ?? false,
      soundName: json['soundName'] as String?,
      scheduledAt: DateTime.parse(json['scheduledAt'] as String),
      sentAt: json['sentAt'] != null
          ? DateTime.parse(json['sentAt'] as String)
          : null,
      totalUsers: json['totalUsers'] as int? ?? 0,
      deliveredCount: json['deliveredCount'] as int? ?? 0,
      failedCount: json['failedCount'] as int? ?? 0,
      isRead: json['isRead'] as bool? ?? false,
      readAt: json['readAt'] != null
          ? DateTime.parse(json['readAt'] as String)
          : null,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'message': message,
      'imageUrl': imageUrl,
      'linkUrl': linkUrl,
      'openInApp': openInApp,
      'soundName': soundName,
      'scheduledAt': scheduledAt.toIso8601String(),
      'sentAt': sentAt?.toIso8601String(),
      'totalUsers': totalUsers,
      'deliveredCount': deliveredCount,
      'failedCount': failedCount,
      'isRead': isRead,
      'readAt': readAt?.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
    };
  }

  BroadcastModel copyWith({
    String? id,
    String? title,
    String? message,
    String? imageUrl,
    String? linkUrl,
    bool? openInApp,
    String? soundName,
    DateTime? scheduledAt,
    DateTime? sentAt,
    int? totalUsers,
    int? deliveredCount,
    int? failedCount,
    bool? isRead,
    DateTime? readAt,
    DateTime? createdAt,
  }) {
    return BroadcastModel(
      id: id ?? this.id,
      title: title ?? this.title,
      message: message ?? this.message,
      imageUrl: imageUrl ?? this.imageUrl,
      linkUrl: linkUrl ?? this.linkUrl,
      openInApp: openInApp ?? this.openInApp,
      soundName: soundName ?? this.soundName,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      sentAt: sentAt ?? this.sentAt,
      totalUsers: totalUsers ?? this.totalUsers,
      deliveredCount: deliveredCount ?? this.deliveredCount,
      failedCount: failedCount ?? this.failedCount,
      isRead: isRead ?? this.isRead,
      readAt: readAt ?? this.readAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        message,
        imageUrl,
        linkUrl,
        openInApp,
        soundName,
        scheduledAt,
        sentAt,
        totalUsers,
        deliveredCount,
        failedCount,
        isRead,
        readAt,
        createdAt,
      ];
}
