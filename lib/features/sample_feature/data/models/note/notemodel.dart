import 'package:hive/hive.dart';
import 'package:notista/features/sample_feature/domain/entities/note/notemodel.dart';

part 'notemodel.g.dart';

@HiveType(typeId: 0)
class NoteModel extends Note with HiveObjectMixin {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String userId;

  @HiveField(2)
  final String title;

  @HiveField(3)
  final String color;

  @HiveField(4)
  final String type;

  @HiveField(5)
  final bool isPasswordProtected;

  @HiveField(6)
  final String? password;

  @HiveField(7)
  final String content;

  @HiveField(8)
  final bool isPinned;

  @HiveField(9)
  final bool isArchived;

  @HiveField(10)
  final bool isDeleted;

  @HiveField(11)
  final List<String> tags;

  @HiveField(12)
  final String createdAt;

  @HiveField(13)
  final String updatedAt;

  @HiveField(14)
  final String lastOpened;

  @HiveField(15)
  final String syncStatus;

  @HiveField(16)
  final bool sync;

  NoteModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.color,
    required this.type,
    this.isPasswordProtected = false,
    this.password,
    required this.content,
    this.isPinned = false,
    this.isArchived = false,
    this.isDeleted = false,
    this.tags = const [],
    required this.createdAt,
    required this.updatedAt,
    required this.lastOpened,
    this.syncStatus = "synced",
    this.sync=false,
  }) : super(
    id: id,
    userId: userId,
    title: title,
    color: color,
    type: type,
    isPasswordProtected: isPasswordProtected,
    password: password,
    content: content,
    isPinned: isPinned,
    isArchived: isArchived,
    isDeleted: isDeleted,
    tags: tags,
    createdAt: createdAt,
    updatedAt: updatedAt,
    lastOpened: lastOpened,
    syncStatus: syncStatus,
    sync: sync,
  );

  factory NoteModel.fromJson(Map<String, dynamic> json) {
    return NoteModel(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      title: json['title'] ?? '',
      color: json['color'] ?? 'white',
      type: json['type'] ?? 'note',
      isPasswordProtected: json['isPasswordProtected'] ?? false,
      password: json['password'],
      content: json['content'] ?? '',
      isPinned: json['isPinned'] ?? false,
      isArchived: json['isArchived'] ?? false,
      isDeleted: json['isDeleted'] ?? false,
      tags: (json['tags'] as List<dynamic>?)?.cast<String>() ?? [],
      createdAt: json['createdAt'] ?? DateTime.now().toIso8601String(),
      updatedAt: json['updatedAt'] ?? DateTime.now().toIso8601String(),
      lastOpened: json['lastOpened'] ?? DateTime.now().toIso8601String(),
      syncStatus: json['syncStatus'] ?? 'synced',
      sync: json['sync']?? false,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'userId': userId,
    'title': title,
    'color': color,
    'type': type,
    'isPasswordProtected': isPasswordProtected,
    'password': password,
    'content': content,
    'isPinned': isPinned,
    'isArchived': isArchived,
    'isDeleted': isDeleted,
    'tags': tags,
    'createdAt': createdAt,
    'updatedAt': updatedAt,
    'lastOpened': lastOpened,
    'syncStatus': syncStatus,
    'sync':sync,
  };

  factory NoteModel.fromEntity(Note note) => NoteModel(
    id: note.id,
    userId: note.userId,
    title: note.title,
    color: note.color,
    type: note.type,
    isPasswordProtected: note.isPasswordProtected,
    password: note.password,
    content: note.content,
    isPinned: note.isPinned,
    isArchived: note.isArchived,
    isDeleted: note.isDeleted,
    tags: note.tags,
    createdAt: note.createdAt,
    updatedAt: note.updatedAt,
    lastOpened: note.lastOpened,
    syncStatus: note.syncStatus,
    sync: note.sync,
  );

  Note toEntity() => Note(
    id: id,
    userId: userId,
    title: title,
    color: color,
    type: type,
    isPasswordProtected: isPasswordProtected,
    password: password,
    content: content,
    isPinned: isPinned,
    isArchived: isArchived,
    isDeleted: isDeleted,
    tags: tags,
    createdAt: createdAt,
    updatedAt: updatedAt,
    lastOpened: lastOpened,
    syncStatus: syncStatus,
    sync: sync,
  );
  NoteModel copyWith({
    String? id,
    String? userId,
    String? title,
    String? color,
    String? type,
    bool? isPasswordProtected,
    String? password,
    String? content,
    bool? isPinned,
    bool? isArchived,
    bool? isDeleted,
    List<String>? tags,
    String? createdAt,
    String? updatedAt,
    String? lastOpened,
    String? syncStatus,
    bool? sync,
  }) {
    return NoteModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      color: color ?? this.color,
      type: type ?? this.type,
      isPasswordProtected: isPasswordProtected ?? this.isPasswordProtected,
      password: password ?? this.password,
      content: content ?? this.content,
      isPinned: isPinned ?? this.isPinned,
      isArchived: isArchived ?? this.isArchived,
      isDeleted: isDeleted ?? this.isDeleted,
      tags: tags ?? this.tags,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      lastOpened: lastOpened ?? this.lastOpened,
      syncStatus: syncStatus ?? this.syncStatus,
      sync: sync??this.sync,
    );
  }


}
