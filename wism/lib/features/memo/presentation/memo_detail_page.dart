import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/utils/formats.dart';
import '../../../shared/widgets/app_dialog.dart';
import '../../../shared/widgets/app_toast.dart';
import '../../auth/application/auth_controller.dart';
import '../application/memo_providers.dart';
import '../data/models/memo.dart';
import '../domain/memo_repository.dart';
import 'write_memo_sheet.dart';

/// 메모 상세 — 디자인(MemoDetailPage, 2026-11).
/// 제목 · 작성자/일시 · 본문 · 확인 라인과 N/M 읽음.
/// 확인자가 열면 자동으로 읽음 처리된다. 작성자만 수정·삭제.
class MemoDetailPage extends ConsumerStatefulWidget {
  const MemoDetailPage({super.key, required this.memoId});
  final String memoId;

  @override
  ConsumerState<MemoDetailPage> createState() => _MemoDetailPageState();
}

class _MemoDetailPageState extends ConsumerState<MemoDetailPage> {
  bool _gone = false; // 없는 메모 안내·복귀를 한 번만
  bool _marking = false; // 자동 읽음 요청 중복 방지

  void _refresh() => refreshMemos(ref);

  /// 확인자인데 아직 안 읽었으면 읽음 기록 (build 이후 1회).
  void _autoMarkRead(Memo m) {
    if (!m.isConfirmer || m.isRead || _marking) return;
    _marking = true;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      try {
        await ref.read(memoRepositoryProvider).markRead(m.id);
        if (mounted) _refresh();
      } catch (_) {
        _marking = false; // 실패 시 다음 빌드에서 재시도
      }
    });
  }

  Future<void> _delete() async {
    final ok = await showConfirmDialog(
      context,
      title: '메모를 삭제할까요?',
      message: '삭제한 메모는 되돌릴 수 없습니다.',
      confirmText: '삭제',
      confirmColor: AppColors.danger,
    );
    if (ok != true || !mounted) return;
    try {
      await ref.read(memoRepositoryProvider).delete(widget.memoId);
    } catch (_) {
      if (mounted) showAppToast(context, '삭제하지 못했습니다');
      return;
    }
    _refresh();
    if (!mounted) return;
    showAppToast(context, '삭제되었습니다');
    _leave();
  }

  void _leave() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(memoDetailProvider(widget.memoId));
    final myId = ref.watch(authControllerProvider).user?.id;

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: const Text('메모 상세'),
        // 디자인: 상세는 가운데, 접근 불가(MemoAccessDenied)는 왼쪽 정렬
        centerTitle: !(async.hasError && async.error is MemoNotFoundException),
        actions: [
          async.maybeWhen(
            data: (m) => m.author.id == myId ? _ownerMenu(m) : const SizedBox(width: 48),
            orElse: () => const SizedBox(width: 48),
          ),
        ],
      ),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => _errorView(e),
        data: (m) {
          _autoMarkRead(m);
          return RefreshIndicator(
            onRefresh: () async => ref.invalidate(memoDetailProvider(widget.memoId)),
            child: _body(m),
          );
        },
      ),
    );
  }

  Widget _ownerMenu(Memo m) => PopupMenuButton<String>(
        tooltip: '메모 더보기',
        icon: const Icon(LucideIcons.moreVertical),
        color: AppColors.surface,
        elevation: 8,
        position: PopupMenuPosition.under,
        constraints: const BoxConstraints(minWidth: 120),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: AppColors.cardBorder),
        ),
        onSelected: (v) async {
          if (v == 'edit') {
            final saved = await showWriteMemoSheet(context, edit: m);
            if (saved == true) _refresh();
          } else if (v == 'delete') {
            _delete();
          }
        },
        itemBuilder: (_) => const [
          PopupMenuItem(
            value: 'edit',
            height: 44,
            child: Text('수정',
                style: TextStyle(
                    fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.textTitle)),
          ),
          PopupMenuItem(
            value: 'delete',
            height: 44,
            child: Text('삭제',
                style: TextStyle(
                    fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.danger)),
          ),
        ],
      );

  Widget _body(Memo m) {
    final content = (m.content ?? '').trim();
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
      children: [
        SelectableText(m.title,
            style: const TextStyle(
                fontSize: 24, fontWeight: FontWeight.w700, height: 1.5, color: AppColors.textTitle)),
        const SizedBox(height: 12),
        Text('${m.author.name} · ${fmtDateTime(m.createdAt)}',
            style: const TextStyle(fontSize: 14, color: AppColors.textSub, height: 1.6)),
        if (content.isNotEmpty) ...[
          const SizedBox(height: 24),
          SelectableText(content,
              style: const TextStyle(fontSize: 16, height: 1.7, color: AppColors.textTitle)),
        ],
        const SizedBox(height: 32),
        const Divider(height: 1, color: Color(0x1F14387F)),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: Text(
                '확인 라인${m.line != null ? ' · ${m.line!.name}' : ''}',
                style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textTitle),
              ),
            ),
            // 디자인: 상세의 읽음 현황은 항상 네이비 14/600
            if (m.totalReaders > 0)
              Text('${m.readBy}/${m.totalReaders} 읽음',
                  style: const TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.primary)),
          ],
        ),
        const SizedBox(height: 12),
        if (m.assignees.isEmpty)
          const Text('지정된 확인자가 없습니다',
              style: TextStyle(fontSize: 14, height: 1.6, color: AppColors.textSub))
        else
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final a in m.assignees)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0F2F5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(a.name,
                      style: const TextStyle(
                          fontSize: 13, height: 20 / 13, color: AppColors.textSub)),
                ),
            ],
          ),
      ],
    );
  }

  /// 로드 실패. 404(삭제·없음·권한 없음)는 디자인(MemoAccessDenied) 안내문을 보여준다.
  Widget _errorView(Object error) {
    if (error is MemoNotFoundException) {
      if (!_gone) {
        _gone = true;
        // 목록에 남아 있던 항목 정리
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) ref.invalidate(memoListProvider);
        });
      }
      return const Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
        child: Text('메모를 찾을 수 없거나 접근 권한이 없습니다',
            style: TextStyle(fontSize: 16, height: 1.6, color: AppColors.textSub)),
      );
    }
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(LucideIcons.wifiOff, size: 40, color: AppColors.textMuted),
          const SizedBox(height: 12),
          const Text('메모를 불러오지 못했습니다.',
              style: TextStyle(color: AppColors.textMuted)),
          const SizedBox(height: 12),
          TextButton(
            onPressed: () => ref.invalidate(memoDetailProvider(widget.memoId)),
            child: const Text('다시 시도'),
          ),
        ],
      ),
    );
  }
}
