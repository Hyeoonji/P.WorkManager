import 'package:flutter/material.dart';

import '../domain/memo_repository.dart';
import 'widgets/memo_list_view.dart';
import 'widgets/memo_tab_scaffold.dart';

/// 전체 — 내가 볼 수 있는 메모(내가 쓴 것 + 내가 확인 라인에 든 것).
class AllMemosScreen extends StatelessWidget {
  const AllMemosScreen({super.key});

  @override
  Widget build(BuildContext context) => const MemoTabScaffold(
        title: '전체',
        body: MemoListView(scope: MemoScope.all),
      );
}
