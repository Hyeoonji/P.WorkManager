import '../../auth/data/mock_users.dart';
import '../../auth/data/models/app_user.dart';
import '../domain/memo_draft.dart';
import '../domain/memo_repository.dart';
import 'models/assignee.dart';
import 'models/memo.dart';
import 'models/user_ref.dart';

/// Mock 결재 등급 (사번 → 등급). 실서버는 01.WISMServer/src/approval/approval-lines.ts.
const _mockRoles = {'00000': 'CEO', '00002': '본부장', '00003': '본부장'};

/// Mock 결재 라인 (서버와 동일 구성).
const _mockLines = [
  (id: 'CEO', name: 'CEO', roles: ['CEO']),
  (id: '본부장', name: '본부장', roles: ['본부장', 'CEO']),
];

UserRef _ref(AppUser u) =>
    UserRef(id: u.id, name: u.name, dept: u.dept, position: u.position);

/// 라인 인원(작성자 제외) — 서버 lineMembers()와 같은 규칙.
List<AppUser> _lineMembers(String lineId, String authorId) {
  final line = _mockLines.firstWhere((l) => l.id == lineId);
  final out = <AppUser>[];
  for (final role in line.roles) {
    for (final u in mockUsers) {
      if (_mockRoles[u.employeeNo] == role && u.id != authorId && !out.contains(u)) {
        out.add(u);
      }
    }
  }
  return out;
}

class _StoredMemo {
  _StoredMemo({
    required this.id,
    required this.title,
    required this.content,
    required this.lineId,
    required this.author,
    required this.confirmers,
    required this.createdAt,
  });
  final String id;
  String title;
  String content;
  String lineId;
  final AppUser author;
  List<AppUser> confirmers;
  final DateTime createdAt;
  final Set<String> readers = {};
}

/// 인메모리 저장소 (앱 실행 중 유지, 사용자 전환에도 공유).
class _MemoStore {
  _MemoStore._() {
    final now = DateTime.now();
    AppUser by(String no) => mockUsers.firstWhere((u) => u.employeeNo == no);
    void seed(String title, String content, String line, String authorNo, int hoursAgo) {
      final author = by(authorNo);
      memos.add(_StoredMemo(
        id: 'M${nextId++}',
        title: title,
        content: content,
        lineId: line,
        author: author,
        confirmers: _lineMembers(line, author.id),
        createdAt: now.subtract(Duration(hours: hoursAgo)),
      ));
    }

    seed('한화에어로 IETM 2차 납품 일정 확정', '12월 2주차 납품으로 고객사와 합의했습니다.\n세부 일정은 다음 주 공유드리겠습니다.', '본부장', '00010', 2);
    seed('LIG넥스원 신규 사업 제안 요청', 'IPS 신규 과제 제안 요청이 왔습니다. 검토 부탁드립니다.', 'CEO', '00004', 26);
    seed('사업5실 11월 실적 보고', '수주 2건, 납품 3건 완료.', '본부장', '00008', 50);
  }
  static final instance = _MemoStore._();

  final List<_StoredMemo> memos = [];
  int nextId = 1000;
}

/// 서버 미구축/오프라인 시연용 Mock 메모 리포지토리. 서버와 같은 열람 규칙을 따른다.
class MockMemoRepository implements MemoRepository {
  MockMemoRepository(this._currentUser);
  final AppUser? _currentUser;
  final _store = _MemoStore.instance;

  AppUser get _me => _currentUser ?? mockUsers.first;

  bool _canView(_StoredMemo m) =>
      m.author.id == _me.id || m.confirmers.any((c) => c.id == _me.id);

  Memo _toMemo(_StoredMemo m) {
    final confirmerIds = m.confirmers.map((c) => c.id).toSet();
    final line = _mockLines.firstWhere((l) => l.id == m.lineId);
    return Memo(
      id: m.id,
      title: m.title,
      content: m.content.isEmpty ? null : m.content,
      line: MemoLine(id: line.id, name: line.name),
      author: _ref(m.author),
      assignees: m.confirmers
          .map((c) => Assignee(userId: c.id, name: c.name, confirmed: m.readers.contains(c.id)))
          .toList(),
      createdAt: m.createdAt,
      readBy: m.readers.where(confirmerIds.contains).length,
      totalReaders: m.confirmers.length,
      isRead: m.readers.contains(_me.id),
      isConfirmer: confirmerIds.contains(_me.id),
    );
  }

  _StoredMemo _find(String id) {
    for (final m in _store.memos) {
      if (m.id == id && _canView(m)) return m;
    }
    throw const MemoNotFoundException();
  }

  void _checkLine(String lineId, String authorId) {
    if (!_mockLines.any((l) => l.id == lineId) || _lineMembers(lineId, authorId).isEmpty) {
      throw ArgumentError('결재 라인을 선택해 주세요.');
    }
  }

  @override
  Future<List<Memo>> list({required MemoScope scope, String? query}) async {
    final q = (query ?? '').trim();
    final out = _store.memos.where(_canView).where((m) {
      switch (scope) {
        case MemoScope.all:
          break;
        case MemoScope.my:
          if (m.author.id != _me.id) return false;
        case MemoScope.unread:
          if (!m.confirmers.any((c) => c.id == _me.id) || m.readers.contains(_me.id)) {
            return false;
          }
      }
      return q.isEmpty || m.title.contains(q) || m.content.contains(q);
    }).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return out.map(_toMemo).toList();
  }

  @override
  Future<Memo> detail(String id) async => _toMemo(_find(id));

  @override
  Future<Memo> create(MemoDraft draft) async {
    _checkLine(draft.lineId, _me.id);
    final m = _StoredMemo(
      id: 'M${_store.nextId++}',
      title: draft.title,
      content: draft.content,
      lineId: draft.lineId,
      author: _me,
      confirmers: _lineMembers(draft.lineId, _me.id),
      createdAt: DateTime.now(),
    );
    _store.memos.add(m);
    return _toMemo(m);
  }

  @override
  Future<Memo> update(String id, MemoDraft draft) async {
    final m = _find(id);
    if (m.author.id != _me.id) throw StateError('본인 메모만 수정할 수 있습니다.');
    _checkLine(draft.lineId, _me.id);
    m
      ..title = draft.title
      ..content = draft.content
      ..lineId = draft.lineId
      ..confirmers = _lineMembers(draft.lineId, _me.id);
    return _toMemo(m);
  }

  @override
  Future<void> delete(String id) async {
    final m = _find(id);
    if (m.author.id != _me.id) throw StateError('본인 메모만 삭제할 수 있습니다.');
    _store.memos.remove(m);
  }

  @override
  Future<Memo> markRead(String id) async {
    final m = _find(id);
    if (m.confirmers.any((c) => c.id == _me.id)) m.readers.add(_me.id);
    return _toMemo(m);
  }

  @override
  Future<ApprovalLines> lines() async => ApprovalLines(
        myRole: _mockRoles[_me.employeeNo],
        lines: [
          for (final l in _mockLines)
            if (_lineMembers(l.id, _me.id).isNotEmpty)
              ApprovalLineOption(
                id: l.id,
                name: l.name,
                members: _lineMembers(l.id, _me.id)
                    .map((u) => ApprovalMember(
                          id: u.id,
                          name: u.name,
                          dept: u.dept,
                          position: u.position,
                          role: _mockRoles[u.employeeNo],
                        ))
                    .toList(),
              ),
        ],
      );
}
