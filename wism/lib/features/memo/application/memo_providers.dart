import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/env.dart';
import '../../../core/network/dio_client.dart';
import '../../auth/application/auth_controller.dart';
import '../data/memo_repository_impl.dart';
import '../data/mock_memo_repository.dart';
import '../data/models/memo.dart';
import '../domain/memo_repository.dart';

final memoRepositoryProvider = Provider<MemoRepository>((ref) {
  if (Env.useMockAuth) {
    final user = ref.watch(authControllerProvider).user;
    return MockMemoRepository(user);
  }
  return MemoRepositoryImpl(ref.read(dioProvider));
});

/// 목록 조회 쿼리 (record → 구조적 동등성으로 family 키).
typedef MemoQuery = ({MemoScope scope, String query});

final memoListProvider =
    FutureProvider.autoDispose.family<List<Memo>, MemoQuery>((ref, q) {
  return ref.watch(memoRepositoryProvider).list(scope: q.scope, query: q.query);
});

final memoDetailProvider =
    FutureProvider.autoDispose.family<Memo, String>((ref, id) {
  return ref.watch(memoRepositoryProvider).detail(id);
});

/// 작성 화면용 결재 라인 (로그인 사용자 기준, 세션 동안 캐시).
final approvalLinesProvider = FutureProvider<ApprovalLines>((ref) {
  // 라인 인원은 작성자 본인을 뺀 값이라 사용자마다 다르다 → 계정 바뀌면 다시 로드.
  ref.watch(authControllerProvider.select((s) => s.user?.id));
  return ref.watch(memoRepositoryProvider).lines();
});

/// 메모 생성·수정·삭제·읽음 후 목록/상세를 새로 고친다.
void refreshMemos(WidgetRef ref) {
  ref.invalidate(memoListProvider);
  ref.invalidate(memoDetailProvider);
}
