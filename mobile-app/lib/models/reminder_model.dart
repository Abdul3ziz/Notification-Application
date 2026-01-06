import 'package:equatable/equatable.dart';

enum RecurrenceType {
  none,
  daily,
  weekly,
  monthly,
  custom,
}

enum ReminderStatus {
  active,
  paused,
  completed,
}

class ReminderModel extends Equatable {
  final String id;
  final String userId;
  final String title;
  final String? description;
  final DateTime scheduledTime;
  final RecurrenceType recurrenceType;
  final List<int>? customDays; // For weekly: [1,2,3] = Mon,Tue,Wed
  final String? categoryId;
  final ReminderStatus status;
  final bool hasImage;
  final String? imageUrl;
  final String? localImagePath;
  final bool hasLink;
  final String? linkUrl;
  final bool openInApp;
  final String? soundName;
  final bool enableNotification;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final DateTime? lastTriggeredAt;
  final int notificationId; // For local notifications

  const ReminderModel({
    required this.id,
    required this.userId,
    required this.title,
    this.description,
    required this.scheduledTime,
    this.recurrenceType = RecurrenceType.none,
    this.customDays,
    this.categoryId,
    this.status = ReminderStatus.active,
    this.hasImage = false,
    this.imageUrl,
    this.localImagePath,
    this.hasLink = false,
    this.linkUrl,
    this.openInApp = false,
    this.soundName,
    this.enableNotification = true,
    required this.createdAt,
    this.updatedAt,
    this.lastTriggeredAt,
    required this.notificationId,
  });

  factory ReminderModel.fromJson(Map<String, dynamic> json) {
    return ReminderModel(
      id: json['id'] as String,
      userId: json['userId'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      scheduledTime: DateTime.parse(json['scheduledTime'] as String),
      recurrenceType: RecurrenceType.values.firstWhere(
        (e) => e.name == json['recurrenceType'],
        orElse: () => RecurrenceType.none,
      ),
      customDays: json['customDays'] != null
          ? List<int>.from(json['customDays'] as List)
          : null,
      categoryId: json['categoryId'] as String?,
      status: ReminderStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => ReminderStatus.active,
      ),
      hasImage: json['hasImage'] as bool? ?? false,
      imageUrl: json['imageUrl'] as String?,
      localImagePath: json['localImagePath'] as String?,
      hasLink: json['hasLink'] as bool? ?? false,
      linkUrl: json['linkUrl'] as String?,
      openInApp: json['openInApp'] as bool? ?? false,
      soundName: json['soundName'] as String?,
      enableNotification: json['enableNotification'] as bool? ?? true,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : null,
      lastTriggeredAt: json['lastTriggeredAt'] != null
          ? DateTime.parse(json['lastTriggeredAt'] as String)
          : null,
      notificationId: json['notificationId'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'description': description,
      'scheduledTime': scheduledTime.toIso8601String(),
      'recurrenceType': recurrenceType.name,
      'customDays': customDays,
      'categoryId': categoryId,
      'status': status.name,
      'hasImage': hasImage,
      'imageUrl': imageUrl,
      'localImagePath': localImagePath,
      'hasLink': hasLink,
      'linkUrl': linkUrl,
      'openInApp': openInApp,
      'soundName': soundName,
      'enableNotification': enableNotification,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'lastTriggeredAt': lastTriggeredAt?.toIso8601String(),
      'notificationId': notificationId,
    };
  }

  ReminderModel copyWith({
    String? id,
    String? userId,
    String? title,
    String? description,
    DateTime? scheduledTime,
    RecurrenceType? recurrenceType,
    List<int>? customDays,
    String? categoryId,
    ReminderStatus? status,
    bool? hasImage,
    String? imageUrl,
    String? localImagePath,
    bool? hasLink,
    String? linkUrl,
    bool? openInApp,
    String? soundName,
    bool? enableNotification,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? lastTriggeredAt,
    int? notificationId,
  }) {
    return ReminderModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      description: description ?? this.description,
      scheduledTime: scheduledTime ?? this.scheduledTime,
      recurrenceType: recurrenceType ?? this.recurrenceType,
      customDays: customDays ?? this.customDays,
      categoryId: categoryId ?? this.categoryId,
      status: status ?? this.status,
      hasImage: hasImage ?? this.hasImage,
      imageUrl: imageUrl ?? this.imageUrl,
      localImagePath: localImagePath ?? this.localImagePath,
      hasLink: hasLink ?? this.hasLink,
      linkUrl: linkUrl ?? this.linkUrl,
      openInApp: openInApp ?? this.openInApp,
      soundName: soundName ?? this.soundName,
      enableNotification: enableNotification ?? this.enableNotification,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      lastTriggeredAt: lastTriggeredAt ?? this.lastTriggeredAt,
      notificationId: notificationId ?? this.notificationId,
    );
  }

  @override
  List<Object?> get props => [
        id,
        userId,
        title,
        description,
        scheduledTime,
        recurrenceType,
        customDays,
        categoryId,
        status,
        hasImage,
        imageUrl,
        localImagePath,
        hasLink,
        linkUrl,
        openInApp,
        soundName,
        enableNotification,
        createdAt,
        updatedAt,
        lastTriggeredAt,
        notificationId,
      ];
}
