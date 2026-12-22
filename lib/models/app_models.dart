import 'package:flutter/material.dart';

enum ActivityCategory {
  all('همه'),
  medical('درمانی'),
  cultural('فرهنگی'),
  livelihood('معیشتی');

  const ActivityCategory(this.label);
  final String label;
}

class ActivityItem {
  const ActivityItem({
    required this.id,
    required this.title,
    required this.date,
    required this.location,
    required this.category,
    required this.summary,
    required this.details,
    required this.icon,
    required this.accentColor,
    required this.volunteersCount,
  });

  final String id;
  final String title;
  final String date;
  final String location;
  final ActivityCategory category;
  final String summary;
  final String details;
  final IconData icon;
  final Color accentColor;
  final int volunteersCount;
}

class NewsItem {
  const NewsItem({
    required this.id,
    required this.title,
    required this.date,
    required this.tag,
    required this.summary,
    required this.body,
    required this.icon,
    required this.accentColor,
  });

  final String id;
  final String title;
  final String date;
  final String tag;
  final String summary;
  final String body;
  final IconData icon;
  final Color accentColor;
}

class MediaLesson {
  const MediaLesson({
    required this.id,
    required this.title,
    required this.durationMinutes,
    required this.description,
    required this.keyTakeaways,
    required this.icon,
  });

  final String id;
  final String title;
  final int durationMinutes;
  final String description;
  final List<String> keyTakeaways;
  final IconData icon;
}

class EtamOption {
  const EtamOption({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.icon,
    required this.iconColor,
  });

  final String id;
  final String title;
  final String subtitle;
  final String description;
  final IconData icon;
  final Color iconColor;
}

class ProgramEvent {
  const ProgramEvent({
    required this.id,
    required this.title,
    required this.dayAndTime,
    required this.place,
    required this.type,
    required this.isUpcoming,
  });

  final String id;
  final String title;
  final String dayAndTime;
  final String place;
  final String type;
  final bool isUpcoming;
}

class DonationRecord {
  const DonationRecord({
    required this.id,
    required this.title,
    required this.amount,
    required this.dateLabel,
    required this.trackingCode,
  });

  final String id;
  final String title;
  final int amount;
  final String dateLabel;
  final String trackingCode;
}

class NotificationItem {
  const NotificationItem({
    required this.id,
    required this.title,
    required this.body,
    required this.timeLabel,
    this.isRead = false,
  });

  final String id;
  final String title;
  final String body;
  final String timeLabel;
  final bool isRead;

  NotificationItem copyWith({bool? isRead}) {
    return NotificationItem(
      id: id,
      title: title,
      body: body,
      timeLabel: timeLabel,
      isRead: isRead ?? this.isRead,
    );
  }
}

class ContactMessage {
  const ContactMessage({
    required this.senderName,
    required this.phone,
    required this.message,
    required this.dateLabel,
  });

  final String senderName;
  final String phone;
  final String message;
  final String dateLabel;
}
