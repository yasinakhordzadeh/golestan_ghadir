import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/app_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'auth_screen.dart';

class EtamScreen extends StatelessWidget {
  const EtamScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const GolestanSubPageHeader(title: 'اطعام غدیر'),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(14),
              children: [
                const VisualHeroBanner(
                  title: 'اطعام غدیر',
                  subtitle: 'با هم، سفره ولایت را رنگین کنیم...',
                  badgeText: 'نذر و همدلی علوی',
                  icon: Icons.restaurant_menu_rounded,
                  height: 170,
                  gradientColors: [
                    Color(0xFF0E6830),
                    Color(0xFF28964D),
                    Color(0xFFE4BE50),
                  ],
                ),
                const SizedBox(height: 14),
                ...MockData.etamOptions.map(
                  (option) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        onTap: () => _handleOptionTap(context, option),
                        leading: CircleAvatar(
                          backgroundColor:
                              option.iconColor.withValues(alpha: 0.14),
                          child: Icon(option.icon, color: option.iconColor),
                        ),
                        title: Text(
                          option.title,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: GolestanColors.textPrimary,
                          ),
                        ),
                        subtitle: Text(
                          option.subtitle,
                          style: const TextStyle(
                            fontSize: 12,
                            color: GolestanColors.textSecondary,
                          ),
                        ),
                        trailing: const Icon(
                          Icons.chevron_right_rounded,
                          color: GolestanColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => _showPhotoGallery(context),
                    icon: const Icon(Icons.photo_camera_rounded),
                    label: const Text('گزارش تصویری'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _handleOptionTap(BuildContext context, EtamOption option) {
    if (option.id == 'e5') {
      _showNazrDialog(context);
      return;
    }

    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 26),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: option.iconColor.withValues(alpha: 0.14),
                  child: Icon(option.icon, color: option.iconColor),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    option.title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              option.description,
              style: const TextStyle(
                fontSize: 14,
                height: 1.7,
                color: GolestanColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(ctx).pop();
                  _showNazrDialog(context);
                },
                child: const Text('ثبت مشارکت در این بخش'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showNazrDialog(BuildContext context) async {
    final ok = await ensureRegistered(
      context,
      actionTitle: 'ثبت نذر و مشارکت اطعام غدیر',
    );
    if (!ok || !context.mounted) return;
    final controller = TextEditingController(text: '150000');
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'نذر و مشارکت اطعام غدیر',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
        ),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'مبلغ نذر (تومان)',
            prefixIcon: Icon(Icons.favorite_rounded, color: Colors.redAccent),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('انصراف'),
          ),
          ElevatedButton(
            onPressed: () {
              final amount =
                  int.tryParse(controller.text.replaceAll(RegExp(r'[^0-9]'), '')) ??
                      0;
              if (amount < 1000) return;
              final appState = AppStateScope.of(context);
              appState.addDonation(title: 'نذر اطعام غدیر', amount: amount);
              Navigator.of(ctx).pop();
              showGolestanSuccessDialog(
                context,
                title: 'نذر شما ثبت شد',
                message:
                    'مشارکت شما به مبلغ ${formatToman(amount)} در پویش اطعام غدیر ثبت گردید.',
                detail: 'کد پیگیری: ${appState.donations.first.trackingCode}',
              );
            },
            child: const Text('ثبت نذر'),
          ),
        ],
      ),
    );
  }

  void _showPhotoGallery(BuildContext context) {
    final items = [
      ('طبخ ۵۰۰ پرس غذای گرم', 'آشپزخانه مرکزی گلستان غدیر', Icons.soup_kitchen_rounded),
      ('بسته‌بندی کیک عید غدیر', 'کمیته بانوان غدیریون', Icons.cake_rounded),
      ('توزیع غذا در مناطق محروم', 'گروه جهادی خدمت', Icons.delivery_dining_rounded),
      ('پویش کاشت گل در محله', 'نوجوانان غدیریون', Icons.local_florist_rounded),
    ];

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'گزارش تصویری اطعام غدیر',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: items.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1.15,
              ),
              itemBuilder: (_, idx) {
                final (title, subtitle, icon) = items[idx];
                return Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: const LinearGradient(
                      colors: [
                        GolestanColors.darkGreen,
                        GolestanColors.lightGreen,
                      ],
                      begin: Alignment.topRight,
                      end: Alignment.bottomLeft,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(icon, color: GolestanColors.warmGold, size: 34),
                      const SizedBox(height: 8),
                      Text(
                        title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 12.5,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 10.5,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
