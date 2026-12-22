import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/app_models.dart';
import '../theme/app_theme.dart';

/// سرویس دریافت محتوای آنلاین و بررسی نسخه جدید از مخزن گیت‌هاب
class RemoteContentService {
  RemoteContentService._();

  static const String currentVersion = '1.0.0';
  static const int currentBuild = 1;

  /// پس از ساخت مخزن گیت‌هاب، نام کاربری خود را جایگزین YOUR_USERNAME کنید
  static const String githubOwner = 'yasinakhordzadeh';
  static const String githubRepo = 'golestan_ghadir_app';
  static const String branch = 'main';

  static String get remoteJsonUrl =>
      'https://raw.githubusercontent.com/$githubOwner/$githubRepo/$branch/github_content/remote_content.json';

  static String get releasesPageUrl =>
      'https://github.com/$githubOwner/$githubRepo/releases/latest';

  static bool get isConfigured => githubOwner != 'YOUR_USERNAME';

  static Future<RemoteContentPayload?> fetchRemoteContent() async {
    if (!isConfigured) return null;
    try {
      final response = await http
          .get(Uri.parse(remoteJsonUrl))
          .timeout(const Duration(seconds: 8));
      if (response.statusCode != 200) return null;

      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is! Map<String, dynamic>) return null;
      return RemoteContentPayload.fromJson(decoded);
    } catch (_) {
      return null;
    }
  }
}

class RemoteContentPayload {
  const RemoteContentPayload({
    required this.latestVersion,
    required this.latestBuild,
    required this.forceUpdate,
    required this.apkDownloadUrl,
    required this.updateNotes,
    required this.notifications,
    required this.news,
    required this.programs,
  });

  final String latestVersion;
  final int latestBuild;
  final bool forceUpdate;
  final String apkDownloadUrl;
  final String updateNotes;
  final List<NotificationItem> notifications;
  final List<NewsItem> news;
  final List<ProgramEvent> programs;

  bool get hasNewVersion => latestBuild > RemoteContentService.currentBuild;

  factory RemoteContentPayload.fromJson(Map<String, dynamic> json) {
    final rawNotifications = (json['notifications'] as List?) ?? const [];
    final rawNews = (json['news'] as List?) ?? const [];
    final rawPrograms = (json['programs'] as List?) ?? const [];

    return RemoteContentPayload(
      latestVersion: (json['latestVersion'] ?? '1.0.0').toString(),
      latestBuild: (json['latestBuild'] as num?)?.toInt() ?? 1,
      forceUpdate: json['forceUpdate'] == true,
      apkDownloadUrl: (json['apkDownloadUrl'] ?? '').toString(),
      updateNotes: (json['updateNotes'] ?? '').toString(),
      notifications: rawNotifications.whereType<Map<String, dynamic>>().map((n) {
        return NotificationItem(
          id: (n['id'] ?? '').toString(),
          title: (n['title'] ?? '').toString(),
          body: (n['body'] ?? '').toString(),
          timeLabel: (n['timeLabel'] ?? 'جدید').toString(),
        );
      }).toList(),
      news: rawNews.whereType<Map<String, dynamic>>().map((item) {
        return NewsItem(
          id: (item['id'] ?? '').toString(),
          title: (item['title'] ?? '').toString(),
          date: (item['date'] ?? '').toString(),
          tag: (item['tag'] ?? 'اطلاعیه').toString(),
          summary: (item['summary'] ?? '').toString(),
          body: (item['body'] ?? item['content'] ?? '').toString(),
          icon: Icons.campaign_rounded,
          accentColor: GolestanColors.primaryGreen,
        );
      }).toList(),
      programs: rawPrograms.whereType<Map<String, dynamic>>().map((p) {
        return ProgramEvent(
          id: (p['id'] ?? '').toString(),
          title: (p['title'] ?? '').toString(),
          dayAndTime: (p['dayAndTime'] ?? '').toString(),
          place: (p['place'] ?? '').toString(),
          type: (p['type'] ?? 'برنامه').toString(),
          isUpcoming: p['isUpcoming'] != false,
        );
      }).toList(),
    );
  }
}
