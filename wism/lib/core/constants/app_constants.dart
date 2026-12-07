/// 앱 버전 표시 — 화면에 보여줄 때는 항상 이 값을 쓴다.
/// ⚠️ pubspec.yaml 의 `version:` 과 반드시 같이 올릴 것.
abstract class AppInfo {
  static const version = '1.4.0';
  static const versionLabel = 'v$version';
}
