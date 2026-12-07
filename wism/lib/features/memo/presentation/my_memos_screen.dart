import 'package:flutter/material.dart';

import '../domain/memo_repository.dart';
import 'widgets/memo_list_view.dart';
import 'widgets/memo_tab_scaffold.dart';

/// 내 작성 메모.
class MyMemosScreen extends StatelessWidget {
  const MyMemosScreen({super.key});

  @override
  Widget build(BuildContext context) => const MemoTabScaffold(
        title: '내 작성 메모',
        body: MemoListView(scope: MemoScope.my),
      );
}
