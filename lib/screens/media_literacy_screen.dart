import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/app_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class MediaLiteracyScreen extends StatelessWidget {
  const MediaLiteracyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);

    return Scaffold(
      body: Column(
        children: [
          const GolestanSubPageHeader(title: 'سواد رسانه‌ای'),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(14),
              children: [
                const VisualHeroBanner(
                  title: 'سواد رسانه‌ای',
                  subtitle: 'با سواد رسانه‌ای، آگاهانه در فضای مجازی باشیم',
                  badgeText: 'آموزش و آگاهی دیجیتال',
                  icon: Icons.verified_user_rounded,
                  height: 170,
                  gradientColors: [
                    Color(0xFF104B66),
                    Color(0xFF187C5C),
                    Color(0xFF3DA66C),
                  ],
                ),
                const SizedBox(height: 14),
                ...MockData.mediaLessons.map((lesson) {
                  final isDone =
                      appState.completedLessonIds.contains(lesson.id);
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () => _openLessonSheet(context, lesson),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              Container(
                                width: 68,
                                height: 58,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFF135C75),
                                      GolestanColors.primaryGreen,
                                    ],
                                  ),
                                ),
                                child: Icon(
                                  lesson.icon,
                                  color: Colors.white,
                                  size: 28,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      lesson.title,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w800,
                                        color: GolestanColors.textPrimary,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Row(
                                      children: [
                                        Text(
                                          'مدت: ${toPersianDigits('${lesson.durationMinutes}')} دقیقه',
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: GolestanColors.textSecondary,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        if (isDone) ...[
                                          const SizedBox(width: 8),
                                          const Icon(
                                            Icons.check_circle_rounded,
                                            size: 16,
                                            color: GolestanColors.primaryGreen,
                                          ),
                                          const SizedBox(width: 3),
                                          const Text(
                                            'مشاهده شده',
                                            style: TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w700,
                                              color:
                                                  GolestanColors.primaryGreen,
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(
                                Icons.play_circle_fill_rounded,
                                color: GolestanColors.primaryGreen,
                                size: 28,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 6),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => _openRegistrationDialog(context),
                    icon: const Icon(Icons.school_rounded),
                    label: const Text('ثبت‌نام در کارگاه آموزشی'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _openLessonSheet(BuildContext context, MediaLesson lesson) {
    final appState = AppStateScope.of(context);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 26),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              lesson.title,
              style: const TextStyle(
                fontSize: 16.5,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'زمان مطالعه و آموزش: ${toPersianDigits('${lesson.durationMinutes}')} دقیقه',
              style: const TextStyle(
                fontSize: 12.5,
                color: GolestanColors.primaryGreen,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              lesson.description,
              style: const TextStyle(fontSize: 13.8, height: 1.65),
            ),
            const SizedBox(height: 12),
            const Text(
              'نکات کلیدی این درس:',
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
            ),
            const SizedBox(height: 6),
            ...lesson.keyTakeaways.map(
              (point) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.check_circle_outline_rounded,
                      size: 18,
                      color: GolestanColors.primaryGreen,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        point,
                        style: const TextStyle(fontSize: 13.2, height: 1.5),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  appState.toggleLessonCompleted(lesson.id);
                  Navigator.of(ctx).pop();
                },
                child: Text(
                  appState.completedLessonIds.contains(lesson.id)
                      ? 'ثبت شده به عنوان مطالعه کامل'
                      : 'تکمیل و ثبت آموزش',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openRegistrationDialog(BuildContext context) {
    final nameCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'ثبت‌نام در کارگاه سواد رسانه‌ای',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(
                labelText: 'نام و نام خانوادگی',
                prefixIcon: Icon(Icons.person_rounded),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: phoneCtrl,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'شماره تماس',
                prefixIcon: Icon(Icons.phone_rounded),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('بستن'),
          ),
          ElevatedButton(
            onPressed: () {
              final appState = AppStateScope.of(context);
              appState.registerWorkshop('کارگاه حضوری سواد رسانه‌ای');
              Navigator.of(ctx).pop();
              showGolestanSuccessDialog(
                context,
                title: 'ثبت‌نام با موفقیت انجام شد',
                message:
                    'نام شما در لیست شرکت‌کنندگان کارگاه آموزشی سواد رسانه‌ای ثبت گردید.',
                detail: 'زمان و مکان دقیق از طریق پیامک اطلاع‌رسانی می‌شود.',
              );
            },
            child: const Text('ثبت‌نام'),
          ),
        ],
      ),
    );
  }
}
