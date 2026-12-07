import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../onboarding/presentation/onboarding_screen.dart';

/// 도움말 (#2) — 디자인 HelpScreen 기반. 확인자/확인 완료 워딩.
class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('도움말'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 48),
        children: [
          _section('WISM이란?', [
            _body('대표이사·본부장께 업무를 보고하고, 누가 읽었는지 확인하는 앱입니다.'),
            const SizedBox(height: 8),
            _body('보고는 받는 사람(확인 라인)과 쓴 사람만 볼 수 있습니다.'),
          ]),
          const SizedBox(height: 12),
          _section('이렇게 사용하세요', const [
            _StepItem(
                title: '보고 작성하기',
                body:
                    "오른쪽 아래 [+] 버튼을 누릅니다. 첫 줄에 쓴 내용이 제목이 되고, 그 아래가 본문입니다. '확인 라인'에서 CEO 또는 본부장을 고른 뒤 [저장]을 누르면 해당 분들께 전달됩니다."),
            _StepItem(
                title: '받은 보고 확인하기',
                body: "홈에 아직 읽지 않은 보고가 모입니다. 글을 열면 자동으로 '읽음'이 기록되고 홈에서 사라집니다."),
            _StepItem(
                title: '읽음 현황 보기',
                body:
                    "'2/3 읽음'은 확인 라인 3명 중 2명이 읽었다는 뜻입니다. 상세 화면에서 이름 옆 체크로 누가 읽었는지 볼 수 있습니다."),
            _StepItem(
                title: '찾기',
                body: "'전체'는 내가 볼 수 있는 모든 보고, '내 작성 메모'는 내가 쓴 보고입니다. 위쪽 검색창에 제목·내용을 넣어 찾습니다."),
            _StepItem(
                title: '알림',
                body: '오른쪽 위 종 모양에서 새 보고 소식을 봅니다. 알림은 프로필 > 설정에서 켜고 끌 수 있습니다.'),
          ]),
          const SizedBox(height: 12),
          _section('용어 설명', [
            for (final (i, t) in _terms.indexed)
              _TermItem(term: t.$1, desc: t.$2, isFirst: i == 0),
          ]),
          const SizedBox(height: 12),
          // 온보딩 다시 보기
          Material(
            color: const Color(0xFFEBF3FB),
            borderRadius: BorderRadius.circular(16),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () => Navigator.of(context, rootNavigator: true).push(
                MaterialPageRoute(
                  builder: (ctx) =>
                      OnboardingScreen(onFinish: () => Navigator.pop(ctx)),
                ),
              ),
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 14),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(LucideIcons.circlePlay, size: 18, color: AppColors.primary),
                    SizedBox(width: 8),
                    Text('처음 안내 다시 보기',
                        style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary)),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Center(
            child: Text('WISM ${AppInfo.versionLabel} · Wintek Corp.',
                style: TextStyle(fontSize: 12, color: AppColors.textMuted)),
          ),
        ],
      ),
    );
  }

  static const List<(String, String)> _terms = [
    ('확인 라인', '보고를 받는 사람. CEO(대표이사) 또는 본부장(본부장 2명 + CEO)'),
    ('읽음', '확인 라인에 든 분이 글을 열면 자동으로 남는 기록'),
    ('2/3 읽음', '확인 라인 3명 중 2명이 읽음'),
    ('미확인 메모', '내가 확인 라인에 들어 있는데 아직 열어보지 않은 보고'),
  ];

  Widget _section(String title, List<Widget> children) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textTitle)),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }

  static Widget _body(String text) => Text(text,
      style: const TextStyle(
          fontSize: 16, height: 1.9, color: AppColors.textBody));
}

class _StepItem extends StatelessWidget {
  const _StepItem({required this.title, required this.body});
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 7,
                height: 7,
                decoration: const BoxDecoration(
                    color: AppColors.primary, shape: BoxShape.circle),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(title,
                    style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textTitle)),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.only(left: 15),
            child: Text(body,
                style: const TextStyle(
                    fontSize: 16, height: 1.9, color: AppColors.textBody)),
          ),
        ],
      ),
    );
  }
}

class _TermItem extends StatelessWidget {
  const _TermItem(
      {required this.term, required this.desc, required this.isFirst});
  final String term;
  final String desc;
  final bool isFirst;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(top: isFirst ? 0 : 12, bottom: 12),
      decoration: isFirst
          ? null
          : const BoxDecoration(
              border: Border(top: BorderSide(color: AppColors.divider))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(term,
              style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary)),
          const SizedBox(height: 4),
          Text(desc,
              style: const TextStyle(
                  fontSize: 16, height: 1.85, color: AppColors.textBody)),
        ],
      ),
    );
  }
}
