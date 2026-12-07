/// 메모 작성/수정 입력값. 제목칸 없이 첫 줄이 제목이 된다(아이폰 메모 방식).
class MemoDraft {
  MemoDraft({required this.title, required this.content, required this.lineId});

  /// 편집기 원문 → 첫 번째 비어있지 않은 줄 = 제목, 그 아래 = 본문.
  factory MemoDraft.fromText(String text, {required String lineId}) {
    final s = splitMemoText(text);
    return MemoDraft(title: s.title, content: s.content, lineId: lineId);
  }

  final String title;
  final String content;
  final String lineId; // 결재 라인 id ('CEO' | '본부장')

  Map<String, dynamic> toJson() => {
        'title': title,
        'content': content,
        'line': lineId,
      };
}

/// 원문을 제목(첫 줄)과 본문으로 나눈다. 본문 앞뒤 빈 줄은 정리.
({String title, String content}) splitMemoText(String value) {
  final lines = value.replaceAll('\r\n', '\n').replaceAll('\r', '\n').split('\n');
  final first = lines.indexWhere((l) => l.trim().isNotEmpty);
  if (first < 0) return (title: '', content: '');
  final title = lines[first].trim();
  final content = lines.sublist(first + 1).join('\n').trim();
  return (title: title, content: content);
}
