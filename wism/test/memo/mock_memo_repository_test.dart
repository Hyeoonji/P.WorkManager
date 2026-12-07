import 'package:flutter_test/flutter_test.dart';
import 'package:wism/features/auth/data/mock_users.dart';
import 'package:wism/features/memo/data/mock_memo_repository.dart';
import 'package:wism/features/memo/domain/memo_draft.dart';
import 'package:wism/features/memo/domain/memo_repository.dart';

/// 결재라인 열람 규칙: 작성자 + 확인 라인 인원만 볼 수 있다.
void main() {
  final ceo = findMockUser('00000')!; // 이태경
  final dirA = findMockUser('00002')!; // 이재철
  final dirB = findMockUser('00003')!; // 이경우
  final teamLead = findMockUser('00010')!; // 박정규 팀장
  final other = findMockUser('00011')!; // 황동기 팀장

  MockMemoRepository as(user) => MockMemoRepository(user);

  test('라인 구성 — 팀장: CEO[이태경], 본부장[이재철·이경우·이태경]', () async {
    final l = await as(teamLead).lines();
    expect(l.myRole, isNull);
    expect(l.lines.map((x) => x.id), ['CEO', '본부장']);
    expect(l.lines[0].members.map((m) => m.name), ['이태경']);
    expect(l.lines[1].members.map((m) => m.name), ['이재철', '이경우', '이태경']);
  });

  test('본부장이 쓰면 본인 제외, CEO는 CEO 라인 없음', () async {
    final d = await as(dirA).lines();
    expect(d.lines[1].members.map((m) => m.name), ['이경우', '이태경']);
    final c = await as(ceo).lines();
    expect(c.myRole, 'CEO');
    expect(c.lines.map((x) => x.id), ['본부장']);
  });

  test('CEO 직속 보고는 본부장·다른 팀장이 못 본다', () async {
    final memo = await as(teamLead)
        .create(MemoDraft.fromText('CEO 직보 테스트\n내용', lineId: 'CEO'));
    expect(memo.totalReaders, 1);

    expect((await as(ceo).list(scope: MemoScope.all)).any((m) => m.id == memo.id), isTrue);
    expect((await as(dirA).list(scope: MemoScope.all)).any((m) => m.id == memo.id), isFalse);
    expect((await as(other).list(scope: MemoScope.all)).any((m) => m.id == memo.id), isFalse);
    expect(() => as(dirB).detail(memo.id), throwsA(isA<MemoNotFoundException>()));
  });

  test('본부장 라인 — 본부장 2 + CEO, 읽음 N/M 과 홈(미확인)', () async {
    final memo = await as(teamLead)
        .create(MemoDraft.fromText('본부장 보고 테스트', lineId: '본부장'));
    expect(memo.totalReaders, 3);
    expect(memo.readBy, 0);

    expect((await as(dirA).list(scope: MemoScope.unread)).any((m) => m.id == memo.id), isTrue);
    final read = await as(dirA).markRead(memo.id);
    expect(read.readBy, 1);
    expect((await as(dirA).list(scope: MemoScope.unread)).any((m) => m.id == memo.id), isFalse);

    // 작성자가 열어도 읽음 집계에 안 들어간다
    final byAuthor = await as(teamLead).markRead(memo.id);
    expect(byAuthor.readBy, 1);
    expect(byAuthor.assignees.where((a) => a.confirmed).map((a) => a.name), ['이재철']);
  });

  test('내 작성 메모 / 작성자만 수정', () async {
    final memo = await as(teamLead).create(MemoDraft.fromText('내 글', lineId: 'CEO'));
    expect((await as(teamLead).list(scope: MemoScope.my)).any((m) => m.id == memo.id), isTrue);
    expect((await as(ceo).list(scope: MemoScope.my)).any((m) => m.id == memo.id), isFalse);
    expect(
      () => as(ceo).update(memo.id, MemoDraft.fromText('x', lineId: 'CEO')),
      throwsA(isA<StateError>()),
    );
  });
}
