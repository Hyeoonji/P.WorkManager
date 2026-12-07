import 'package:freezed_annotation/freezed_annotation.dart';

import 'assignee.dart';
import 'user_ref.dart';

part 'memo.freezed.dart';
part 'memo.g.dart';

/// 결재 라인 (메모에 붙은 값). 구 메모(개편 전)는 null.
@freezed
abstract class MemoLine with _$MemoLine {
  const factory MemoLine({required String id, required String name}) = _MemoLine;

  factory MemoLine.fromJson(Map<String, dynamic> json) =>
      _$MemoLineFromJson(json);
}

/// 메모 = 결재라인 보고 (2026-11 개편).
/// 제목은 본문 첫 줄, 확인자는 결재 라인 인원, 읽음 현황은 N/M.
@freezed
abstract class Memo with _$Memo {
  const factory Memo({
    required String id,
    required String title,
    String? content,
    MemoLine? line,
    required UserRef author,
    @Default(<Assignee>[]) List<Assignee> assignees,
    required DateTime createdAt,
    @Default(0) int readBy, // 읽은 확인자 수 (N)
    @Default(0) int totalReaders, // 확인자 수 (M)
    @Default(false) bool isRead, // 내가 읽었는지
    @Default(false) bool isConfirmer, // 내가 이 메모의 확인자인지
  }) = _Memo;

  factory Memo.fromJson(Map<String, dynamic> json) => _$MemoFromJson(json);
}

extension MemoX on Memo {
  /// 확인자 전원 읽음.
  bool get allRead => totalReaders > 0 && readBy >= totalReaders;

  /// 편집기용 원문: 첫 줄 = 제목, 나머지 = 본문.
  String get fullText =>
      (content ?? '').isEmpty ? title : '$title\n$content';
}
