import '../data/models/memo.dart';
import 'memo_draft.dart';

/// 메모가 이미 삭제됐거나, 존재하지 않거나, 열람 권한이 없을 때(서버 404).
/// 서버는 권한 없는 메모도 존재 여부를 숨기려고 404로 응답한다.
class MemoNotFoundException implements Exception {
  const MemoNotFoundException();
}

/// 메모 목록 조회 범위.
/// - all: 내가 볼 수 있는 전체 (내가 쓴 것 + 내가 확인자인 것)
/// - my: 내가 작성한 것
/// - unread: 내가 확인자인데 아직 안 읽은 것 (홈)
enum MemoScope { all, my, unread }

/// 결재 라인 인원.
class ApprovalMember {
  const ApprovalMember({
    required this.id,
    required this.name,
    this.dept,
    this.position,
    this.role,
  });
  final String id;
  final String name;
  final String? dept;
  final String? position;
  final String? role; // 'CEO' | '본부장'

  factory ApprovalMember.fromJson(Map<String, dynamic> j) => ApprovalMember(
        id: '${j['id']}',
        name: j['name'] as String? ?? '',
        dept: j['dept'] as String?,
        position: j['position'] as String?,
        role: j['role'] as String?,
      );
}

/// 작성 화면에서 고를 수 있는 결재 라인 (작성자 본인은 인원에서 제외된 상태).
class ApprovalLineOption {
  const ApprovalLineOption({
    required this.id,
    required this.name,
    required this.members,
  });
  final String id;
  final String name;
  final List<ApprovalMember> members;

  factory ApprovalLineOption.fromJson(Map<String, dynamic> j) =>
      ApprovalLineOption(
        id: j['id'] as String,
        name: j['name'] as String,
        members: (j['members'] as List? ?? const [])
            .map((e) => ApprovalMember.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
}

/// GET /memos/lines 응답.
class ApprovalLines {
  const ApprovalLines({this.myRole, required this.lines});
  final String? myRole; // 내 결재 등급 (없으면 일반 직원)
  final List<ApprovalLineOption> lines;

  factory ApprovalLines.fromJson(Map<String, dynamic> j) => ApprovalLines(
        myRole: j['myRole'] as String?,
        lines: (j['lines'] as List? ?? const [])
            .map((e) => ApprovalLineOption.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
}

abstract class MemoRepository {
  /// 최신순 목록. [query]는 제목·본문 검색.
  Future<List<Memo>> list({required MemoScope scope, String? query});

  Future<Memo> detail(String id);
  Future<Memo> create(MemoDraft draft);
  Future<Memo> update(String id, MemoDraft draft);
  Future<void> delete(String id);

  /// 읽음 처리 (확인자만 기록됨). 갱신된 메모 반환.
  Future<Memo> markRead(String id);

  /// 작성 화면용 결재 라인.
  Future<ApprovalLines> lines();
}
