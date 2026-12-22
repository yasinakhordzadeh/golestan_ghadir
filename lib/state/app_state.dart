import 'dart:typed_data';
import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/app_models.dart';
import '../services/remote_content_service.dart';

/// مدیریت وضعیت مرکزی اپلیکیشن (حساب کاربری، تاریخچه کمک‌ها، ثبت‌نام کارگاه‌ها و اعلان‌ها)
class AppState extends ChangeNotifier {
  bool isRegistered = false;
  bool isPhoneVerified = false;
  String userName = 'کاربر مهمان';
  String userPhone = '';
  String userCity = 'اهواز، خوزستان';
  Uint8List? avatarBytes;
  int selectedAvatarIndex = 0;

  bool get isVolunteerRegistered => isRegistered;

  final List<DonationRecord> _donations = [
    const DonationRecord(
      id: 'd1',
      title: 'صدقه اول ماه (پویش مهر)',
      amount: 100000,
      dateLabel: '۱۴۰۵/۰۷/۰۱',
      trackingCode: 'GH-405701',
    ),
    const DonationRecord(
      id: 'd2',
      title: 'مشارکت در پویش اطعام غدیر',
      amount: 200000,
      dateLabel: '۱۴۰۵/۰۶/۱۸',
      trackingCode: 'GH-405618',
    ),
  ];

  final Set<String> _completedLessonIds = {};
  final List<String> _registeredWorkshops = [];
  final List<ContactMessage> _sentMessages = [];
  List<NewsItem> _remoteNews = [];
  List<ProgramSchedule> _remotePrograms = [];
  RemoteContentPayload? latestRemotePayload;
  bool isSyncingRemote = false;

  final List<NotificationItem> _notifications = [
    const NotificationItem(
      id: 'n1',
      title: 'پویش بزرگ اطعام غدیر آغاز شد',
      body: 'امکان ثبت نذر و مشارکت در پخت غذای گرم برای نیازمندان فعال شد.',
      timeLabel: '۲ ساعت پیش',
    ),
    const NotificationItem(
      id: 'n2',
      title: 'فراخوان اردوی جهادی سلامت',
      body: 'ثبت‌نام کادر درمان و نیروهای داوطلب برای اعزام پایان هفته باز است.',
      timeLabel: 'دیروز',
    ),
    const NotificationItem(
      id: 'n3',
      title: 'کارگاه جدید سواد رسانه‌ای',
      body: 'درس «تشخیص اخبار جعلی» با زمان ۶ دقیقه به بخش آموزشی اضافه شد.',
      timeLabel: '۳ روز پیش',
      isRead: true,
    ),
  ];

  List<DonationRecord> get donations => List.unmodifiable(_donations);
  List<NotificationItem> get notifications => List.unmodifiable(_notifications);
  List<NewsItem> get allNews => [..._remoteNews, ...MockData.news];
  List<ProgramSchedule> get allPrograms =>
      [..._remotePrograms, ...MockData.programs];
  List<String> get registeredWorkshops =>
      List.unmodifiable(_registeredWorkshops);
  List<ContactMessage> get sentMessages => List.unmodifiable(_sentMessages);
  Set<String> get completedLessonIds => Set.unmodifiable(_completedLessonIds);

  int get unreadNotificationsCount =>
      _notifications.where((n) => !n.isRead).length;

  int get totalDonatedAmount =>
      _donations.fold(0, (sum, item) => sum + item.amount);

  void completeRegistration({
    required String name,
    required String phone,
    required String city,
    Uint8List? avatar,
    int? avatarIndex,
  }) {
    isRegistered = true;
    isPhoneVerified = true;
    userName = name.trim();
    userPhone = phone.trim();
    userCity = city.trim().isEmpty ? 'اهواز، خوزستان' : city.trim();
    if (avatar != null) {
      avatarBytes = avatar;
    }
    if (avatarIndex != null) {
      selectedAvatarIndex = avatarIndex;
    }
    notifyListeners();
  }

  void updateAvatar({Uint8List? avatar, int? avatarIndex}) {
    if (avatar != null) {
      avatarBytes = avatar;
    } else if (avatarIndex != null) {
      avatarBytes = null;
      selectedAvatarIndex = avatarIndex;
    }
    notifyListeners();
  }

  void updateProfile({
    required String name,
    required String phone,
    required String city,
    bool? phoneVerified,
  }) {
    userName = name.trim();
    userPhone = phone.trim();
    userCity = city.trim();
    if (phoneVerified != null) {
      isPhoneVerified = phoneVerified;
    }
    notifyListeners();
  }

  void logout() {
    isRegistered = false;
    isPhoneVerified = false;
    userName = 'کاربر مهمان';
    userPhone = '';
    avatarBytes = null;
    selectedAvatarIndex = 0;
    notifyListeners();
  }

  void addDonation({required String title, required int amount}) {
    final code = 'GH-${DateTime.now().millisecondsSinceEpoch % 1000000}';
    _donations.insert(
      0,
      DonationRecord(
        id: 'd_${DateTime.now().microsecondsSinceEpoch}',
        title: title,
        amount: amount,
        dateLabel: 'امروز',
        trackingCode: code,
      ),
    );
    notifyListeners();
  }

  void toggleLessonCompleted(String lessonId) {
    if (_completedLessonIds.contains(lessonId)) {
      _completedLessonIds.remove(lessonId);
    } else {
      _completedLessonIds.add(lessonId);
    }
    notifyListeners();
  }

  void registerWorkshop(String workshopName) {
    if (!_registeredWorkshops.contains(workshopName)) {
      _registeredWorkshops.add(workshopName);
      notifyListeners();
    }
  }

  void addContactMessage(ContactMessage msg) {
    _sentMessages.insert(0, msg);
    notifyListeners();
  }

  void markAllNotificationsRead() {
    for (var i = 0; i < _notifications.length; i++) {
      _notifications[i] = _notifications[i].copyWith(isRead: true);
    }
    notifyListeners();
  }

  /// همگام‌سازی محتوا و بررسی نسخه جدید از مخزن گیت‌هاب
  Future<RemoteContentPayload?> syncFromGitHub() async {
    if (isSyncingRemote) return latestRemotePayload;
    isSyncingRemote = true;
    notifyListeners();

    final payload = await RemoteContentService.fetchRemoteContent();
    isSyncingRemote = false;

    if (payload != null) {
      latestRemotePayload = payload;
      _remoteNews = payload.news;
      _remotePrograms = payload.programs;

      final existingIds = _notifications.map((n) => n.id).toSet();
      for (final remoteNotif in payload.notifications.reversed) {
        if (!existingIds.contains(remoteNotif.id)) {
          _notifications.insert(0, remoteNotif);
        }
      }
    }
    notifyListeners();
    return payload;
  }
}

class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({
    super.key,
    required AppState state,
    required super.child,
  }) : super(notifier: state);

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppStateScope>();
    assert(scope != null, 'AppStateScope not found in widget tree.');
    return scope!.notifier!;
  }
}
