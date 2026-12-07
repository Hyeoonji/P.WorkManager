import 'package:dio/dio.dart';

import '../domain/memo_draft.dart';
import '../domain/memo_repository.dart';
import 'models/memo.dart';

/// 실서버 메모 리포지토리 (Dio). USE_MOCK_AUTH=false 일 때 사용.
class MemoRepositoryImpl implements MemoRepository {
  MemoRepositoryImpl(this._dio);
  final Dio _dio;

  /// 서버 404(삭제·없음·권한없음)를 구분된 예외로.
  Future<T> _guard<T>(Future<T> Function() run) async {
    try {
      return await run();
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) throw const MemoNotFoundException();
      rethrow;
    }
  }

  @override
  Future<List<Memo>> list({required MemoScope scope, String? query}) async {
    final res = await _dio.get<Map<String, dynamic>>('/memos', queryParameters: {
      'scope': scope.name,
      if (query != null && query.trim().isNotEmpty) 'q': query.trim(),
    });
    return (res.data!['items'] as List)
        .map((e) => Memo.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<Memo> detail(String id) => _guard(() async {
        final res = await _dio.get<Map<String, dynamic>>('/memos/$id');
        return Memo.fromJson(res.data!);
      });

  @override
  Future<Memo> create(MemoDraft draft) async {
    final res =
        await _dio.post<Map<String, dynamic>>('/memos', data: draft.toJson());
    return Memo.fromJson(res.data!);
  }

  @override
  Future<Memo> update(String id, MemoDraft draft) => _guard(() async {
        final res = await _dio.put<Map<String, dynamic>>('/memos/$id',
            data: draft.toJson());
        return Memo.fromJson(res.data!);
      });

  @override
  Future<void> delete(String id) => _guard(() => _dio.delete('/memos/$id'));

  @override
  Future<Memo> markRead(String id) => _guard(() async {
        final res = await _dio.post<Map<String, dynamic>>('/memos/$id/read');
        return Memo.fromJson(res.data!);
      });

  @override
  Future<ApprovalLines> lines() async {
    final res = await _dio.get<Map<String, dynamic>>('/memos/lines');
    return ApprovalLines.fromJson(res.data!);
  }
}
