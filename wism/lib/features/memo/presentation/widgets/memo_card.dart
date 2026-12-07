import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/utils/formats.dart';
import '../../data/models/memo.dart';

/// 읽음 완료 초록 (디자인 #2E7D52).
const readCompleteColor = Color(0xFF2E7D52);

/// 디자인(MemoCard, 2026-11) 메모 카드 — 제목·본문 2줄·작성자/일시·N/M 읽음.
class MemoCard extends StatelessWidget {
  const MemoCard({super.key, required this.memo, required this.onTap});

  final Memo memo;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final content = (memo.content ?? '').trim();
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
        boxShadow: const [
          BoxShadow(color: Color(0x0F14387F), blurRadius: 4, offset: Offset(0, 1)),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  memo.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textTitle,
                    height: 1.5,
                  ),
                ),
                if (content.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    content,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontSize: 14, color: AppColors.textSub, height: 1.6),
                  ),
                ],
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${memo.author.name} · ${fmtDateTime(memo.createdAt)}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontSize: 13, color: AppColors.textSub, height: 1.6),
                      ),
                    ),
                    if (memo.totalReaders > 0) ...[
                      const SizedBox(width: 12),
                      ReadCountLabel(memo: memo, fontSize: 13),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// "N/M 읽음" — 전원 읽으면 초록 + 체크.
class ReadCountLabel extends StatelessWidget {
  const ReadCountLabel({super.key, required this.memo, this.fontSize = 14});
  final Memo memo;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final done = memo.allRead;
    final color = done ? readCompleteColor : AppColors.primary;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (done) ...[
          Icon(LucideIcons.check, size: fontSize + 1, color: color),
          const SizedBox(width: 4),
        ],
        Text(
          '${memo.readBy}/${memo.totalReaders} 읽음',
          style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w500, color: color),
        ),
      ],
    );
  }
}
