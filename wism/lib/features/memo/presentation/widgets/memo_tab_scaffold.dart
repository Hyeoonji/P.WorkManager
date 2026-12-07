import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../notification/presentation/widgets/notification_bell.dart';
import '../../application/memo_providers.dart';
import '../write_memo_sheet.dart';

/// 메모 작성 FAB — 저장되면 목록 갱신.
class WriteMemoFab extends ConsumerWidget {
  const WriteMemoFab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => Container(
        // 디자인(FloatingActionButton): 56 원형 네이비, 그림자 0 4 16 navy 35%
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [BoxShadow(color: Color(0x5914387F), blurRadius: 16, offset: Offset(0, 4))],
        ),
        child: FloatingActionButton(
          tooltip: '새 메모 작성',
          heroTag: null, // 탭마다 FAB가 있어 기본 hero 태그가 겹친다

          onPressed: () async {
            final ok = await showWriteMemoSheet(context);
            if (ok == true) refreshMemos(ref);
          },
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          highlightElevation: 0,
          shape: const CircleBorder(),
          child: const Icon(LucideIcons.plus500, size: 24),
        ),
      );
}

/// 탭 공용 스캐폴드 (헤더 + 본문 + 작성 FAB).
class MemoTabScaffold extends StatelessWidget {
  const MemoTabScaffold({super.key, required this.title, required this.body});

  final String title;
  final Widget body;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(title), actions: const [NotificationBell()]),
        body: body,
        floatingActionButton: const WriteMemoFab(),
      );
}
