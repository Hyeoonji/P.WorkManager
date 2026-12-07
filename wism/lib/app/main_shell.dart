import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../core/theme/app_colors.dart';
import '../features/memo/application/memo_providers.dart';

/// 메인 셸 — 디자인(MobileTabBar, 2026-11) 하단 탭 4개: 홈·전체·내 작성 메모·프로필.
class MainShell extends ConsumerWidget {
  final StatefulNavigationShell navigationShell;
  const MainShell({super.key, required this.navigationShell});

  static const _tabs = [
    // active = 굵기 2.5 (디자인 stroke-[2.5px])
    (icon: LucideIcons.house, active: LucideIcons.house500, label: '홈'),
    (icon: LucideIcons.fileText, active: LucideIcons.fileText500, label: '전체'),
    (icon: LucideIcons.bookOpen, active: LucideIcons.bookOpen500, label: '내 작성 메모'),
    (icon: LucideIcons.user, active: LucideIcons.user500, label: '프로필'),
  ];

  void _onTap(int index, WidgetRef ref) {
    // 탭 이동 시 최신 목록으로
    ref.invalidate(memoListProvider);
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = navigationShell.currentIndex;
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border(
            top: BorderSide(color: AppColors.primary.withValues(alpha: 0.1)),
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.08),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        // 하단 제스처 영역 여백: max(16, 시스템 inset) — 디자인 h-[max(16px,safe-area)]
        child: Padding(
          padding: EdgeInsets.only(
            left: 8,
            right: 8,
            bottom: MediaQuery.paddingOf(context).bottom.clamp(16.0, double.infinity),
          ),
          child: SizedBox(
            height: 64,
            child: Row(
              children: List.generate(_tabs.length, (i) {
                final t = _tabs[i];
                final selected = i == current;
                final color =
                    selected ? AppColors.primary : AppColors.iconInactive;
                return Expanded(
                  child: InkWell(
                    onTap: () => _onTap(i, ref),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(selected ? t.active : t.icon, size: 20, color: color),
                        const SizedBox(height: 4),
                        Text(
                          t.label,
                          style: TextStyle(
                            fontSize: 12,
                            color: color,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}
