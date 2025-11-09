class Note {
  final String id;
  final String userId;
  final String title;
  final String color;
  final String type;
  final bool isPasswordProtected;
  final String? password;
  final String content;
  final bool isPinned;
  final bool isArchived;
  final bool isDeleted;
  final List<String> tags;
  final String createdAt;
  final String updatedAt;
  final String lastOpened;
  final String syncStatus;
  final bool sync;

  const Note({
    required this.id,
    required this.userId,
    required this.title,
    required this.color,
    required this.type,
    this.isPasswordProtected = false,
    this.password,
    this.content = '',
    this.isPinned = false,
    this.isArchived = false,
    this.isDeleted = false,
    this.tags = const [],
    required this.createdAt,
    required this.updatedAt,
    required this.lastOpened,
    this.syncStatus = 'synced',
    this.sync=false,
  });

  Note copyWith({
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
    return Note(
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
      sync: sync ?? this.sync,
    );
  }
}
