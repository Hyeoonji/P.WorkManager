import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../auth/application/auth_controller.dart';
import '../../help/presentation/help_screen.dart';
import '../application/profile_providers.dart';

/// 프로필 — 디자인(ProfileScreen, 2026-11).
/// 프로필 수정은 제외 (정보는 회사 인사시스템 WGSOM 소유, 읽기 전용).
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authControllerProvider).user;
    final pushEnabled = ref.watch(pushEnabledProvider);

    if (user == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final initials = user.name.characters.take(2).toString();
    final sub = [user.dept, user.position]
        .where((e) => e != null && e.isNotEmpty)
        .join(' · ');

    return Scaffold(
      appBar: AppBar(title: const Text('프로필')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _card(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: const BoxDecoration(
                            color: Color(0xFFEBF3FB), shape: BoxShape.circle),
                        alignment: Alignment.center,
                        child: Text(initials,
                            style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primary)),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(user.name,
                                style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textTitle)),
                            if (sub.isNotEmpty) ...[
                              const SizedBox(height: 4),
                              Text(sub,
                                  style: const TextStyle(
                                      fontSize: 14, color: AppColors.textSub, height: 1.6)),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1, color: AppColors.divider),
                _infoRow(LucideIcons.mail, '이메일', user.email),
                const Divider(height: 1, indent: 16, endIndent: 16, color: AppColors.divider),
                _infoRow(LucideIcons.phone, '전화번호', user.phone),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Padding(
            padding: EdgeInsets.only(left: 4, bottom: 8),
            child: Text('설정',
                style: TextStyle(
                    fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.textSub)),
          ),
          _card(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      const Icon(LucideIcons.bell, size: 20, color: AppColors.primary),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('푸시 알림',
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.textTitle)),
                            SizedBox(height: 4),
                            Text('휴대폰으로 받는 알림',
                                style: TextStyle(fontSize: 13, color: AppColors.textSub)),
                          ],
                        ),
                      ),
                      _Switch(
                        value: pushEnabled,
                        onChanged: (v) => ref.read(pushEnabledProvider.notifier).set(v),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1, color: AppColors.divider),
                _row(
                  label: '앱 버전',
                  trailing: const Text(AppInfo.versionLabel,
                      style: TextStyle(fontSize: 14, color: AppColors.textSub)),
                ),
                // 도움말은 디자인에 없지만 1차 수정 요구(도움말·온보딩 다시보기)라 유지
                const Divider(height: 1, color: AppColors.divider),
                _row(
                  label: '도움말',
                  trailing: const Icon(LucideIcons.chevronRight,
                      size: 18, color: AppColors.textMuted),
                  onTap: () => Navigator.of(context)
                      .push(MaterialPageRoute(builder: (_) => const HelpScreen())),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          InkWell(
            onTap: () => ref.read(authControllerProvider.notifier).logout(),
            borderRadius: BorderRadius.circular(12),
            child: const SizedBox(
              height: 48,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(LucideIcons.logOut, size: 16, color: AppColors.danger),
                  SizedBox(width: 8),
                  Text('로그아웃',
                      style: TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w500, color: AppColors.danger)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _card({required Widget child}) => Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.cardBorder),
          boxShadow: const [
            BoxShadow(color: Color(0x0F14387F), blurRadius: 4, offset: Offset(0, 1)),
          ],
        ),
        child: child,
      );

  Widget _infoRow(IconData icon, String label, String? value) => Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: const Color(0xFFEBF3FB),
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.center,
              child: Icon(icon, size: 16, color: AppColors.primary),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: const TextStyle(fontSize: 13, color: AppColors.textSub)),
                  const SizedBox(height: 4),
                  Text((value == null || value.isEmpty) ? '—' : value,
                      style: const TextStyle(fontSize: 15, color: AppColors.textTitle)),
                ],
              ),
            ),
          ],
        ),
      );

  Widget _row({required String label, required Widget trailing, VoidCallback? onTap}) =>
      InkWell(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 56),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: Text(label,
                    style: const TextStyle(fontSize: 15, color: AppColors.textTitle)),
              ),
              trailing,
            ],
          ),
        ),
      );
}

/// 디자인 스위치 — 48×28, ON 네이비 / OFF #CBD4DF, 노브 20.
class _Switch extends StatelessWidget {
  const _Switch({required this.value, required this.onChanged});
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) => Semantics(
        toggled: value,
        label: '푸시 알림',
        child: GestureDetector(
          onTap: () => onChanged(!value),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 48,
            height: 28,
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: value ? AppColors.primary : const Color(0xFFCBD4DF),
              borderRadius: BorderRadius.circular(14),
            ),
            child: AnimatedAlign(
              duration: const Duration(milliseconds: 200),
              alignment: value ? Alignment.centerRight : Alignment.centerLeft,
              child: Container(
                width: 20,
                height: 20,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(color: Color(0x22000000), blurRadius: 2, offset: Offset(0, 1)),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
}
