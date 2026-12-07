// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'memo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MemoLine _$MemoLineFromJson(Map<String, dynamic> json) =>
    _MemoLine(id: json['id'] as String, name: json['name'] as String);

Map<String, dynamic> _$MemoLineToJson(_MemoLine instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
};

_Memo _$MemoFromJson(Map<String, dynamic> json) => _Memo(
  id: json['id'] as String,
  title: json['title'] as String,
  content: json['content'] as String?,
  line: json['line'] == null
      ? null
      : MemoLine.fromJson(json['line'] as Map<String, dynamic>),
  author: UserRef.fromJson(json['author'] as Map<String, dynamic>),
  assignees:
      (json['assignees'] as List<dynamic>?)
          ?.map((e) => Assignee.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <Assignee>[],
  createdAt: DateTime.parse(json['createdAt'] as String),
  readBy: (json['readBy'] as num?)?.toInt() ?? 0,
  totalReaders: (json['totalReaders'] as num?)?.toInt() ?? 0,
  isRead: json['isRead'] as bool? ?? false,
  isConfirmer: json['isConfirmer'] as bool? ?? false,
);

Map<String, dynamic> _$MemoToJson(_Memo instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'content': instance.content,
  'line': instance.line,
  'author': instance.author,
  'assignees': instance.assignees,
  'createdAt': instance.createdAt.toIso8601String(),
  'readBy': instance.readBy,
  'totalReaders': instance.totalReaders,
  'isRead': instance.isRead,
  'isConfirmer': instance.isConfirmer,
};
