import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/theme/app_colors.dart';
import '../../application/memo_providers.dart';
import '../../domain/memo_repository.dart';
import '../memo_detail_page.dart';
import 'memo_card.dart';

/// 상세 화면을 열고, 닫히면 목록을 새로 고친다.
Future<void> openMemoDetail(BuildContext context, WidgetRef ref, String id) async {
  await Navigator.of(context, rootNavigator: true)
      .push(MaterialPageRoute(builder: (_) => MemoDetailPage(memoId: id)));
  refreshMemos(ref);
}

/// 빈 목록/오류 안내 카드.
class MemoEmptyCard extends StatelessWidget {
  const MemoEmptyCard(this.message, {super.key});
  final String message;

  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Text(message,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 14, color: AppColors.textSub, height: 1.6)),
      );
}

/// 전체/내 작성 메모 목록 — 디자인(MemoList): 검색 + 총 N건 + 카드 (최신순).
class MemoListView extends ConsumerStatefulWidget {
  const MemoListView({super.key, required this.scope});
  final MemoScope scope;

  @override
  ConsumerState<MemoListView> createState() => _MemoListViewState();
}

class _MemoListViewState extends ConsumerState<MemoListView> {
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(memoListProvider((scope: widget.scope, query: _query)));
    final empty = _query.trim().isNotEmpty
        ? '검색 결과가 없습니다'
        : widget.scope == MemoScope.my
            ? '아직 작성한 메모가 없습니다'
            : '등록된 메모가 없습니다';

    return RefreshIndicator(
      onRefresh: () async => ref.invalidate(memoListProvider),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
        children: [
          _searchBar(),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Text('총 ${async.asData?.value.length ?? 0}건',
                style: const TextStyle(fontSize: 13, color: AppColors.textSub)),
          ),
          ...async.when(
            loading: () => const [
              Padding(
                padding: EdgeInsets.only(top: 48),
                child: Center(child: CircularProgressIndicator()),
              ),
            ],
            error: (_, _) => const [MemoEmptyCard('목록을 불러오지 못했습니다.')],
            data: (list) => list.isEmpty
                ? [MemoEmptyCard(empty)]
                : [
                    for (final m in list)
                      MemoCard(memo: m, onTap: () => openMemoDetail(context, ref, m.id)),
                  ],
          ),
        ],
      ),
    );
  }

  Widget _searchBar() {
    OutlineInputBorder border(Color c, double w) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: c, width: w),
        );
    return TextField(
      controller: _searchController,
      style: const TextStyle(fontSize: 14),
      textInputAction: TextInputAction.search,
      onChanged: (v) => setState(() => _query = v),
      decoration: InputDecoration(
        hintText: '메모 검색',
        hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 14),
        prefixIcon: const Icon(LucideIcons.search, size: 16, color: AppColors.textMuted),
        filled: true,
        fillColor: AppColors.surface,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        enabledBorder: border(AppColors.border, 1),
        focusedBorder: border(AppColors.primary, 1), // 디자인 AppInput: 포커스 = 네이비
        border: border(AppColors.border, 1),
        suffixIcon: _query.isEmpty
            ? null
            : IconButton(
                tooltip: '검색어 지우기',
                icon: const Icon(LucideIcons.x, size: 20, color: AppColors.textSub),
                onPressed: () {
                  _searchController.clear();
                  setState(() => _query = '');
                },
              ),
      ),
    );
  }
}
