import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/utils/formats.dart';
import '../../memo/presentation/memo_detail_page.dart';
import '../application/notification_providers.dart';
import '../data/models/app_notification.dart';

/// 오른쪽에서 슬라이드인하는 알림 드로어 — 디자인(NotificationPanel, 2026-11).
Future<void> showNotificationPanel(BuildContext context) {
  return showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: '알림',
    barrierColor: Colors.black.withValues(alpha: 0.40),
    transitionDuration: const Duration(milliseconds: 200),
    pageBuilder: (_, _, _) => Align(
      alignment: Alignment.centerRight,
      child: _NotificationPanel(rootContext: context),
    ),
    transitionBuilder: (_, anim, _, child) => SlideTransition(
      position: Tween(begin: const Offset(1, 0), end: Offset.zero).animate(
        CurvedAnimation(parent: anim, curve: Curves.easeOut),
      ),
      child: child,
    ),
  );
}

class _NotificationPanel extends ConsumerWidget {
  const _NotificationPanel({required this.rootContext});
  final BuildContext rootContext;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(notificationsProvider);
    final width = (MediaQuery.sizeOf(context).width * 0.85).clamp(0.0, 408.0);
    final unread = async.asData?.value.where((n) => !n.isRead).length ?? 0;

    return Material(
      color: AppColors.surface,
      elevation: 0,
      child: Container(
        width: width,
        height: double.infinity,
        decoration: const BoxDecoration(
          boxShadow: [BoxShadow(color: Color(0x24000000), blurRadius: 24, offset: Offset(-4, 0))],
          color: AppColors.surface,
        ),
        child: SafeArea(
          child: Column(
            children: [
              _header(context, ref, unread),
              Expanded(
                child: async.when(
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (_, _) => const Center(
                      child: Text('알림을 불러오지 못했습니다.',
                          style: TextStyle(color: AppColors.textSub))),
                  data: (items) => items.isEmpty
                      ? _empty()
                      : ListView.separated(
                          itemCount: items.length,
                          separatorBuilder: (_, _) =>
                              const Divider(height: 1, color: AppColors.divider),
                          itemBuilder: (_, i) => _tile(context, ref, items[i]),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header(BuildContext context, WidgetRef ref, int unread) => Container(
        constraints: const BoxConstraints(minHeight: 56),
        padding: const EdgeInsets.only(left: 16, right: 4),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: AppColors.divider)),
        ),
        child: Row(
          children: [
            const Expanded(
              child: Text('알림',
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textTitle)),
            ),
            TextButton(
              onPressed: unread == 0
                  ? null
                  : () async {
                      await ref.read(notificationRepositoryProvider).markAllRead();
                      ref.invalidate(notificationsProvider);
                      ref.invalidate(unreadCountProvider);
                    },
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primary,
                disabledForegroundColor: AppColors.textMuted,
                minimumSize: const Size(44, 44),
                padding: const EdgeInsets.symmetric(horizontal: 8),
                textStyle: const TextStyle(fontFamily: 'Pretendard', fontSize: 14, fontWeight: FontWeight.w500),
              ),
              child: const Text('모두 읽음'),
            ),
            IconButton(
              tooltip: '알림 닫기',
              onPressed: () => Navigator.pop(context),
              icon: const Icon(LucideIcons.x, size: 20, color: AppColors.textSub),
            ),
          ],
        ),
      );

  Widget _empty() => const Padding(
        padding: EdgeInsets.symmetric(vertical: 64, horizontal: 20),
        child: Column(
          children: [
            Icon(LucideIcons.bell, size: 32, color: AppColors.textMuted),
            SizedBox(height: 12),
            Text('새로운 알림이 없습니다',
                style: TextStyle(fontSize: 15, color: AppColors.textSub)),
          ],
        ),
      );

  Widget _tile(BuildContext context, WidgetRef ref, AppNotification n) {
    return Material(
      color: n.isRead ? AppColors.surface : const Color(0xFFF2F7FC),
      child: InkWell(
        onTap: () async {
          await ref.read(notificationRepositoryProvider).markRead(n.id);
          ref.invalidate(notificationsProvider);
          ref.invalidate(unreadCountProvider);
          if (context.mounted) Navigator.pop(context);
          if (n.memoId != null && rootContext.mounted) {
            Navigator.of(rootContext, rootNavigator: true).push(
              MaterialPageRoute(builder: (_) => MemoDetailPage(memoId: n.memoId!)),
            );
          }
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(n.title,
                        style: const TextStyle(fontSize: 13, color: AppColors.textSub)),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    n.isRead ? '읽음' : '미읽음',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: n.isRead ? FontWeight.w400 : FontWeight.w600,
                      color: n.isRead ? AppColors.textSub : AppColors.primary,
                    ),
                  ),
                ],
              ),
              if ((n.content ?? '').isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(n.content!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        height: 1.6,
                        color: AppColors.textTitle)),
              ],
              const SizedBox(height: 8),
              Text(fmtDateTime(n.createdAt),
                  style: const TextStyle(fontSize: 13, color: AppColors.textSub)),
            ],
          ),
        ),
      ),
    );
  }
}
