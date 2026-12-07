import 'models/app_notification.dart';

/// Mock 알림 — 서버와 같은 형태(제목=안내 문구, 내용=메모 제목).
/// memoId 는 MockMemoRepository 시드(M1000~)와 맞춘다.
List<AppNotification> buildSeedNotifications() => [
      AppNotification(
        id: 1,
        type: 'report',
        title: '확인할 메모가 도착했습니다',
        content: '한화에어로 IETM 2차 납품 일정 확정',
        memoId: 'M1000',
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      AppNotification(
        id: 2,
        type: 'report',
        title: '확인할 메모가 도착했습니다',
        content: '사업5실 11월 실적 보고',
        memoId: 'M1002',
        isRead: true,
        createdAt: DateTime.now().subtract(const Duration(hours: 50)),
      ),
    ];
