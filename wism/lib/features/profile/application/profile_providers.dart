import 'package:flutter_riverpod/flutter_riverpod.dart';


/// 푸시 알림 설정 (로컬, 인메모리 — 추후 영속화).
final pushEnabledProvider =
    NotifierProvider<PushEnabledNotifier, bool>(PushEnabledNotifier.new);

class PushEnabledNotifier extends Notifier<bool> {
  @override
  bool build() => true;
  void set(bool value) => state = value;
}
