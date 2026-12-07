import 'package:flutter_test/flutter_test.dart';
import 'package:wism/features/memo/domain/memo_draft.dart';

void main() {
  test('첫 줄 = 제목, 나머지 = 본문 (앞쪽 빈 줄 무시)', () {
    final s = splitMemoText('\n  한화 납품 일정  \n12월 2주차\n\n세부는 추후');
    expect(s.title, '한화 납품 일정');
    expect(s.content, '12월 2주차\n\n세부는 추후');
  });

  test('한 줄만 쓰면 본문 없음', () {
    final d = MemoDraft.fromText('보고드립니다', lineId: 'CEO');
    expect(d.toJson(), {'title': '보고드립니다', 'content': '', 'line': 'CEO'});
  });

  test('빈 입력은 제목 없음', () {
    expect(splitMemoText('  \n \n').title, '');
  });
}
