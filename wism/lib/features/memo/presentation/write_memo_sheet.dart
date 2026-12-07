import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/theme/app_colors.dart';
import '../application/memo_providers.dart';
import '../data/models/memo.dart';
import '../domain/memo_draft.dart';
import '../domain/memo_repository.dart';

// 디자인(MemoDocumentEditor): 첫 줄 24/700/1.5 + 아래 여백 12px(mb-3), 본문 16/400/1.7.
// TextField는 줄별 margin이 없어서, 첫 줄 줄높이를 36+24=60(2.5)으로 두고 위아래로
// 12씩 고르게 나눈 뒤 편집기 위 여백을 12 줄여 같은 위치·같은 간격을 만든다.
const _titleStyle = TextStyle(
  fontSize: 24,
  fontWeight: FontWeight.w700,
  height: 2.5,
  leadingDistribution: TextLeadingDistribution.even,
  color: AppColors.textTitle,
);
const _bodyStyle = TextStyle(
  fontSize: 16,
  fontWeight: FontWeight.w400,
  height: 1.7,
  leadingDistribution: TextLeadingDistribution.even,
  color: AppColors.textTitle,
);

/// 메모 작성/수정 — 디자인(MemoForm, 2026-11) 중앙 모달. 성공 시 true 반환.
/// 제목칸 없이 첫 줄이 제목(아이폰 메모 방식), 아래에 결재(확인) 라인 선택.
Future<bool?> showWriteMemoSheet(BuildContext context, {Memo? edit}) {
  return showDialog<bool>(
    context: context,
    useRootNavigator: true,
    barrierColor: Colors.black.withValues(alpha: 0.45),
    builder: (_) => _WriteMemoDialog(edit: edit),
  );
}

/// 첫 줄만 제목 스타일로 그리는 편집기 컨트롤러.
class _MemoTextController extends TextEditingController {
  _MemoTextController({super.text});

  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    TextStyle? style,
    required bool withComposing,
  }) {
    final t = text;
    final i = t.indexOf('\n');
    if (i < 0) return TextSpan(style: style, children: [TextSpan(text: t, style: _titleStyle)]);
    return TextSpan(style: style, children: [
      TextSpan(text: t.substring(0, i), style: _titleStyle),
      TextSpan(text: t.substring(i), style: _bodyStyle),
    ]);
  }
}

class _WriteMemoDialog extends ConsumerStatefulWidget {
  const _WriteMemoDialog({this.edit});
  final Memo? edit;
  @override
  ConsumerState<_WriteMemoDialog> createState() => _WriteMemoDialogState();
}

class _WriteMemoDialogState extends ConsumerState<_WriteMemoDialog> {
  late final _MemoTextController _text =
      _MemoTextController(text: widget.edit?.fullText ?? '');
  late String? _lineId = widget.edit?.line?.id;
  bool _saving = false;

  bool get _isEdit => widget.edit != null;
  String get _title => splitMemoText(_text.text).title;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  ApprovalLineOption? _selected(ApprovalLines? lines) {
    for (final l in lines?.lines ?? const <ApprovalLineOption>[]) {
      if (l.id == _lineId) return l;
    }
    return null;
  }

  Future<void> _save() async {
    final lineId = _lineId;
    if (_title.isEmpty || lineId == null || _saving) return;
    setState(() => _saving = true);
    final draft = MemoDraft.fromText(_text.text, lineId: lineId);
    try {
      final repo = ref.read(memoRepositoryProvider);
      if (_isEdit) {
        await repo.update(widget.edit!.id, draft);
      } else {
        await repo.create(draft);
      }
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      String msg = '저장에 실패했습니다.';
      if (e is DioException) {
        final data = e.response?.data;
        if (data is Map && data['message'] is String) msg = data['message'] as String;
      } else if (e is MemoNotFoundException) {
        msg = '삭제된 메모입니다.';
      }
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    }
  }

  Future<void> _pickLine(ApprovalLines lines) async {
    FocusScope.of(context).unfocus();
    final picked = await showModalBottomSheet<String>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (_) => _LinePickerSheet(lines: lines.lines, initial: _lineId),
    );
    if (picked != null) setState(() => _lineId = picked);
  }

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final height = (mq.size.height - mq.viewInsets.bottom) * 0.88;
    final width = (mq.size.width * 0.95).clamp(0.0, 480.0);
    final lines = ref.watch(approvalLinesProvider);

    return Dialog(
      insetPadding: const EdgeInsets.all(12),
      backgroundColor: AppColors.surface,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: SizedBox(
        width: width,
        height: height,
        child: Column(
          children: [
            _header(),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0), // 24 - 12 (첫 줄 위 leading 보정)
                child: TextField(
                  controller: _text,
                  autofocus: !_isEdit,
                  expands: true,
                  maxLines: null,
                  keyboardType: TextInputType.multiline,
                  textAlignVertical: TextAlignVertical.top,
                  onChanged: (_) => setState(() {}),
                  style: _bodyStyle,
                  // 기본 strut(forceStrutHeight)이 모든 줄을 본문 높이로 고정해
                  // 제목 줄 24px/간격이 눌린다 → 줄마다 자기 스타일 높이를 쓰게 끈다.
                  strutStyle: StrutStyle.disabled,
                  decoration: const InputDecoration(
                    hintText: '메모 작성',
                    hintStyle: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        height: 2.5,
                        leadingDistribution: TextLeadingDistribution.even,
                        color: AppColors.textMuted),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    filled: false,
                    isCollapsed: true,
                  ),
                ),
              ),
            ),
            _lineSection(lines),
            _footer(lines.asData?.value),
          ],
        ),
      ),
    );
  }

  Widget _header() => Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 8, 8),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: AppColors.cardBorder)),
        ),
        child: Row(
          children: [
            Text(_isEdit ? '메모 수정' : '새 메모 작성',
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textTitle)),
            const Spacer(),
            IconButton(
              tooltip: '메모 닫기',
              onPressed: () => Navigator.pop(context),
              style: IconButton.styleFrom(backgroundColor: AppColors.background),
              icon: const Icon(LucideIcons.x, size: 16, color: AppColors.textSub),
            ),
          ],
        ),
      );

  Widget _lineSection(AsyncValue<ApprovalLines> lines) {
    final data = lines.asData?.value;
    final sel = _selected(data);
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.only(top: 12, bottom: 16),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.cardBorder)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '확인 라인${sel != null ? ' · ${sel.name}' : ''} · ${sel?.members.length ?? 0}명',
                  style: const TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textTitle),
                ),
              ),
              TextButton.icon(
                onPressed: data == null ? null : () => _pickLine(data),
                icon: sel == null ? const Icon(LucideIcons.plus, size: 16) : const SizedBox.shrink(),
                label: Text(sel == null ? '확인 라인 선택' : '변경'),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  textStyle: const TextStyle(fontFamily: 'Pretendard', fontSize: 14, fontWeight: FontWeight.w600),
                  minimumSize: const Size(44, 44),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          if (lines.isLoading)
            const Text('확인 라인을 불러오는 중…',
                style: TextStyle(fontSize: 14, color: AppColors.textSub))
          else if (lines.hasError)
            InkWell(
              onTap: () => ref.invalidate(approvalLinesProvider),
              child: const Text('확인 라인을 불러오지 못했습니다. 눌러서 다시 시도',
                  style: TextStyle(fontSize: 14, color: AppColors.danger)),
            )
          else if (sel == null)
            const Text('지정된 확인 대상자가 없습니다.',
                style: TextStyle(fontSize: 14, color: AppColors.textSub))
          else
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final m in sel.members)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEBF3FB),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(m.name,
                        style: const TextStyle(fontSize: 14, color: AppColors.primary)),
                  ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _footer(ApprovalLines? lines) {
    final canSave = _title.isNotEmpty && _selected(lines) != null && !_saving;
    return Container(
      padding: EdgeInsets.fromLTRB(16, 12, 16, 16),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.cardBorder)),
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () => Navigator.pop(context),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.textSub,
                backgroundColor: AppColors.background,
                side: const BorderSide(color: AppColors.border),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                minimumSize: const Size.fromHeight(48),
              ),
              child: const Text('취소', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: FilledButton(
              onPressed: canSave ? _save : null,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                disabledBackgroundColor: const Color(0xFFD1D9E6),
                disabledForegroundColor: AppColors.iconInactive,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                minimumSize: const Size.fromHeight(48),
              ),
              child: _saving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                  : const Text('저장',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
            ),
          ),
        ],
      ),
    );
  }
}

/// 확인 라인 선택 바텀시트 — 라인 하나를 고르고 [적용].
class _LinePickerSheet extends StatefulWidget {
  const _LinePickerSheet({required this.lines, this.initial});
  final List<ApprovalLineOption> lines;
  final String? initial;

  @override
  State<_LinePickerSheet> createState() => _LinePickerSheetState();
}

class _LinePickerSheetState extends State<_LinePickerSheet> {
  late String? _draft = widget.initial;

  /// 디자인 문구: "CEO 1명" / "본부장 2명 + CEO · 총 3명" (등급별 인원)
  String _describe(ApprovalLineOption l) {
    final counts = <String, int>{};
    for (final m in l.members) {
      final role = m.role ?? m.name;
      counts[role] = (counts[role] ?? 0) + 1;
    }
    final parts = [
      for (final e in counts.entries)
        e.key == 'CEO' && counts.length > 1 ? 'CEO' : '${e.key} ${e.value}명',
    ];
    final text = parts.join(' + ');
    return counts.length > 1 ? '$text · 총 ${l.members.length}명' : text;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text('확인 라인 선택',
                      style: TextStyle(
                          fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textTitle)),
                ),
                IconButton(
                  tooltip: '확인 라인 선택 닫기',
                  onPressed: () => Navigator.pop(context),
                  style: IconButton.styleFrom(backgroundColor: AppColors.background),
                  icon: const Icon(LucideIcons.x, size: 16, color: AppColors.textSub),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (widget.lines.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: Text('선택할 수 있는 확인 라인이 없습니다.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, color: AppColors.textSub)),
              ),
            for (final l in widget.lines) ...[
              _option(l),
              const SizedBox(height: 8),
            ],
            const SizedBox(height: 12),
            FilledButton(
              onPressed: _draft == null ? null : () => Navigator.pop(context, _draft),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                disabledBackgroundColor: const Color(0xFFD1D9E6),
                disabledForegroundColor: AppColors.iconInactive,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                minimumSize: const Size.fromHeight(48),
              ),
              child: const Text('적용',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _option(ApprovalLineOption l) {
    final selected = _draft == l.id;
    return Material(
      color: selected ? const Color(0xFFEBF3FB) : AppColors.surface,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => setState(() => _draft = l.id),
        child: Container(
          constraints: const BoxConstraints(minHeight: 88),
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const Icon(LucideIcons.users, size: 20, color: AppColors.primary),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l.name,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textTitle)),
                    const SizedBox(height: 4),
                    Text(_describe(l),
                        style: const TextStyle(
                            fontSize: 14, color: AppColors.textSub, height: 1.5)),
                  ],
                ),
              ),
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: selected ? AppColors.primary : AppColors.textMuted, width: 2),
                ),
                alignment: Alignment.center,
                child: selected
                    ? Container(
                        width: 12,
                        height: 12,
                        decoration: const BoxDecoration(
                            color: AppColors.primary, shape: BoxShape.circle))
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
