import 'dart:async';

import 'package:flutter/material.dart';

/// 디자인(App.tsx 토스트): 하단 가운데 둥근 알약, 2초 후 사라짐.
/// 배경 rgba(26,35,50,0.88) · 흰 글자 14/500 · 패딩 10×20.
void showAppToast(BuildContext context, String message) {
  final overlay = Navigator.of(context, rootNavigator: true).overlay;
  if (overlay == null) return;
  final bottom = MediaQuery.paddingOf(context).bottom;
  late final OverlayEntry entry;
  entry = OverlayEntry(
    builder: (_) => Positioned(
      left: 0,
      right: 0,
      bottom: bottom > 24 ? bottom : 24,
      child: IgnorePointer(
        child: Center(
          child: Material(
            color: const Color(0xE01A2332),
            shape: const StadiumBorder(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Text(message,
                  style: const TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w500, color: Colors.white)),
            ),
          ),
        ),
      ),
    ),
  );
  overlay.insert(entry);
  Timer(const Duration(seconds: 2), entry.remove);
}
