import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/mock_data.dart';
import '../models/app_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [GolestanColors.darkGreen, GolestanColors.primaryGreen],
            ),
          ),
          child: const SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Text(
                'ارتباط با ما',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(14),
            children: [
              const VisualHeroBanner(
                title: 'با ما در ارتباط باشید',
                subtitle: 'پاسخگوی نظرات، پیشنهادها و درخواست‌های همکاری شما هستیم',
                badgeText: 'مرکز ارتباطات غدیریون',
                icon: Icons.support_agent_rounded,
                height: 160,
                gradientColors: [
                  Color(0xFF0E6830),
                  Color(0xFF28964D),
                  Color(0xFF67B977),
                ],
              ),
              const SizedBox(height: 14),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    children: [
                      _ContactRow(
                        icon: Icons.phone_rounded,
                        title: MockData.phoneDisplay,
                        subtitle: 'کپی شماره تماس',
                        onTap: () {
                          Clipboard.setData(
                            const ClipboardData(text: MockData.phoneRaw),
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('شماره تماس کپی شد.'),
                            ),
                          );
                        },
                      ),
                      const Divider(height: 20),
                      _ContactRow(
                        icon: Icons.location_on_rounded,
                        title: MockData.address,
                        subtitle: 'نشانی دفتر مرکزی',
                        onTap: () {
                          Clipboard.setData(
                            const ClipboardData(text: MockData.address),
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('نشانی کپی شد.'),
                            ),
                          );
                        },
                      ),
                      const Divider(height: 20),
                      _ContactRow(
                        icon: Icons.alternate_email_rounded,
                        title: MockData.socialHandle,
                        subtitle: 'تلگرام • اینستاگرام • ایتا',
                        onTap: () {
                          Clipboard.setData(
                            const ClipboardData(text: MockData.socialHandle),
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('شناسه شبکه‌های اجتماعی کپی شد.'),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => _openMessageDialog(context),
                  icon: const Icon(Icons.send_rounded),
                  label: const Text('ارسال پیام و پیشنهاد'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _openMessageDialog(BuildContext context) {
    final nameCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    final msgCtrl = TextEditingController();

    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'ارسال پیام و پیشنهاد',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'نام شما'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: phoneCtrl,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: 'شماره تماس'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: msgCtrl,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'متن پیام یا پیشنهاد'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('انصراف'),
          ),
          ElevatedButton(
            onPressed: () {
              if (msgCtrl.text.trim().isEmpty) return;
              final appState = AppStateScope.of(context);
              appState.addContactMessage(
                ContactMessage(
                  senderName: nameCtrl.text.trim().isEmpty
                      ? 'کاربر مهمان'
                      : nameCtrl.text.trim(),
                  phone: phoneCtrl.text.trim(),
                  message: msgCtrl.text.trim(),
                  dateLabel: 'امروز',
                ),
              );
              Navigator.of(ctx).pop();
              showGolestanSuccessDialog(
                context,
                title: 'پیام شما ارسال شد',
                message:
                    'از همراهی شما سپاسگزاریم. همکاران ما در اولین فرصت پیام شما را بررسی می‌کنند.',
              );
            },
            child: const Text('ارسال'),
          ),
        ],
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: GolestanColors.mintSurface,
              child: Icon(icon, color: GolestanColors.primaryGreen),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w800,
                      color: GolestanColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      color: GolestanColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.copy_rounded,
              size: 18,
              color: GolestanColors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }
}
