import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/theme/app_colors.dart';
import '../application/memo_providers.dart';
import '../domain/memo_repository.dart';
import 'widgets/memo_card.dart';
import 'widgets/memo_list_view.dart';
import 'widgets/memo_tab_scaffold.dart';

/// 홈 — 디자인(Dashboard, 2026-11): 미확인 메모 건수 + 목록.
/// 미확인 = 내가 확인 라인에 있고 아직 읽지 않은 메모 (다른 확인자의 읽음과 무관).
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  static const _query = (scope: MemoScope.unread, query: '');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(memoListProvider(_query));
    return MemoTabScaffold(
      title: '홈',
      body: RefreshIndicator(
        onRefresh: () async => ref.invalidate(memoListProvider),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
          children: [
            _countCard(async.asData?.value.length),
            const SizedBox(height: 16),
            ...async.when(
              loading: () => const [
                Padding(
                  padding: EdgeInsets.only(top: 48),
                  child: Center(child: CircularProgressIndicator()),
                ),
              ],
              error: (_, _) => const [MemoEmptyCard('불러오지 못했습니다.')],
              data: (list) => list.isEmpty
                  ? const [MemoEmptyCard('표시할 미확인 메모가 없습니다')]
                  : [
                      for (final m in list)
                        MemoCard(memo: m, onTap: () => openMemoDetail(context, ref, m.id)),
                    ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _countCard(int? count) => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.cardBorder),
          boxShadow: const [
            BoxShadow(color: Color(0x0F14387F), blurRadius: 4, offset: Offset(0, 1)),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFFEBF3FB),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(LucideIcons.fileText, size: 20, color: AppColors.skyBlue),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('미확인 메모',
                    style: TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.textSub)),
                const SizedBox(height: 4),
                Text.rich(
                  TextSpan(children: [
                    TextSpan(
                      text: '${count ?? '-'}',
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
                    ),
                    const TextSpan(text: ' 건', style: TextStyle(fontSize: 14)),
                  ]),
                  style: const TextStyle(color: AppColors.primary, height: 1.2),
                ),
              ],
            ),
          ],
        ),
      );
}
