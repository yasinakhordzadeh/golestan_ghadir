import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'auth_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);

    return Column(
      children: [
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                GolestanColors.deepEmerald,
                GolestanColors.darkGreen,
                GolestanColors.primaryGreen,
              ],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(24),
            ),
            boxShadow: [
              BoxShadow(
                color: GolestanColors.darkGreen.withValues(alpha: 0.22),
                blurRadius: 14,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(24),
            ),
            child: Stack(
              children: [
                const Positioned.fill(
                  child: CustomPaint(
                    painter: IslamicPatternPainter(opacity: 0.08, spacing: 36),
                  ),
                ),
                SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                    child: Center(
                      child: Text(
                        'حساب کاربری',
                        style: GolestanFonts.display(
                          fontSize: 22,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(14),
            children: [
              if (!appState.isRegistered)
                _UnregisteredCard(
                  onRegisterTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const AuthScreen()),
                    );
                  },
                )
              else
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () => _showAvatarPickerSheet(context),
                              child: Stack(
                                alignment: Alignment.bottomLeft,
                                children: [
                                  UserAvatarWidget(
                                    avatarBytes: appState.avatarBytes,
                                    avatarIndex: appState.selectedAvatarIndex,
                                    radius: 34,
                                  ),
                                  Container(
                                    padding: const EdgeInsets.all(5),
                                    decoration: BoxDecoration(
                                      color: GolestanColors.primaryGreen,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 1.8,
                                      ),
                                    ),
                                    child: const Icon(
                                      Icons.camera_alt_rounded,
                                      color: Colors.white,
                                      size: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    appState.userName,
                                    style: GolestanFonts.display(
                                      fontSize: 19,
                                      color: GolestanColors.textPrimary,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      Text(
                                        appState.userPhone,
                                        style: const TextStyle(
                                          fontSize: 12.5,
                                          fontWeight: FontWeight.w600,
                                          color: GolestanColors.textSecondary,
                                        ),
                                      ),
                                      if (appState.isPhoneVerified) ...[
                                        const SizedBox(width: 6),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 7,
                                            vertical: 2,
                                          ),
                                          decoration: BoxDecoration(
                                            color: GolestanColors.mintSurface,
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                          child: const Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Icon(
                                                Icons.verified_rounded,
                                                color:
                                                    GolestanColors.primaryGreen,
                                                size: 13,
                                              ),
                                              SizedBox(width: 3),
                                              Text(
                                                'تایید شده',
                                                style: TextStyle(
                                                  fontSize: 10.5,
                                                  fontWeight: FontWeight.w700,
                                                  color:
                                                      GolestanColors.darkGreen,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    appState.userCity,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: GolestanColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              onPressed: () => _editProfileDialog(context),
                              icon: const Icon(
                                Icons.edit_rounded,
                                color: GolestanColors.primaryGreen,
                              ),
                              tooltip: 'ویرایش پروفایل',
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        const Divider(height: 1),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextButton.icon(
                              onPressed: () => _showAvatarPickerSheet(context),
                              icon: const Icon(Icons.photo_camera_rounded,
                                  size: 18),
                              label: const Text('تغییر عکس پروفایل'),
                            ),
                            TextButton.icon(
                              onPressed: () => _confirmLogout(context),
                              style: TextButton.styleFrom(
                                foregroundColor: Colors.redAccent,
                              ),
                              icon: const Icon(Icons.logout_rounded, size: 18),
                              label: const Text('خروج از حساب'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      title: 'مجموع مشارکت‌ها',
                      value: formatToman(appState.totalDonatedAmount),
                      icon: Icons.volunteer_activism_rounded,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _StatCard(
                      title: 'برنامه‌های ثبت‌شده',
                      value:
                          '${toPersianDigits('${appState.registeredWorkshops.length}')} مورد',
                      icon: Icons.event_available_rounded,
                    ),
                  ),
                ],
              ),
              if (appState.registeredWorkshops.isNotEmpty) ...[
                const SizedBox(height: 16),
                const GolestanSectionHeader(title: 'برنامه‌ها و کارگاه‌های من'),
                const SizedBox(height: 8),
                ...appState.registeredWorkshops.map(
                  (w) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Card(
                      child: ListTile(
                        leading: const CircleAvatar(
                          backgroundColor: GolestanColors.mintSurface,
                          child: Icon(
                            Icons.check_circle_rounded,
                            color: GolestanColors.primaryGreen,
                          ),
                        ),
                        title: Text(
                          w,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 13.5,
                          ),
                        ),
                        subtitle: const Text('ثبت‌نام تایید شده'),
                      ),
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 16),
              const GolestanSectionHeader(title: 'سوابق صدقه و مشارکت‌ها'),
              const SizedBox(height: 8),
              ...appState.donations.map(
                (d) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Card(
                    child: ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: GolestanColors.mintSurface,
                        child: Icon(
                          Icons.receipt_long_rounded,
                          color: GolestanColors.primaryGreen,
                        ),
                      ),
                      title: Text(
                        d.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                      subtitle: Text('${d.dateLabel} • کد: ${d.trackingCode}'),
                      trailing: Text(
                        formatToman(d.amount),
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          color: GolestanColors.darkGreen,
                          fontSize: 12.5,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _showAvatarPickerSheet(BuildContext context) {
    final appState = AppStateScope.of(context);
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'تغییر عکس پروفایل',
              style: GolestanFonts.display(
                fontSize: 19,
                color: GolestanColors.textPrimary,
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () async {
                  Navigator.of(ctx).pop();
                  try {
                    final picked = await ImagePicker().pickImage(
                      source: ImageSource.gallery,
                      maxWidth: 512,
                      imageQuality: 82,
                    );
                    if (picked != null) {
                      final bytes = await picked.readAsBytes();
                      appState.updateAvatar(avatar: bytes);
                    }
                  } catch (_) {}
                },
                icon: const Icon(Icons.photo_library_rounded),
                label: const Text('انتخاب از گالری گوشی'),
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'یا انتخاب آواتار آماده:',
              style: TextStyle(
                fontSize: 12.5,
                color: GolestanColors.textSecondary,
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 12,
              children: List.generate(presetAvatars.length, (i) {
                final item = presetAvatars[i];
                return GestureDetector(
                  onTap: () {
                    appState.updateAvatar(avatarIndex: i);
                    Navigator.of(ctx).pop();
                  },
                  child: CircleAvatar(
                    radius: 24,
                    backgroundColor: item.color.withValues(alpha: 0.14),
                    child: Icon(item.icon, color: item.color, size: 24),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmLogout(BuildContext context) {
    final appState = AppStateScope.of(context);
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'خروج از حساب کاربری',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
        ),
        content: const Text(
          'آیا مطمئن هستید که می‌خواهید از حساب کاربری خود خارج شوید؟',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('انصراف'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () {
              appState.logout();
              Navigator.of(ctx).pop();
            },
            child: const Text('خروج'),
          ),
        ],
      ),
    );
  }

  void _editProfileDialog(BuildContext context) {
    final appState = AppStateScope.of(context);
    final nameCtrl = TextEditingController(text: appState.userName);
    final phoneCtrl = TextEditingController(text: appState.userPhone);
    final cityCtrl = TextEditingController(text: appState.userCity);

    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'ویرایش اطلاعات کاربری',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(
                labelText: 'نام و نام خانوادگی',
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: phoneCtrl,
              decoration: const InputDecoration(labelText: 'شماره تماس'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: cityCtrl,
              decoration: const InputDecoration(labelText: 'شهر / محله'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('انصراف'),
          ),
          ElevatedButton(
            onPressed: () {
              appState.updateProfile(
                name: nameCtrl.text.trim(),
                phone: phoneCtrl.text.trim(),
                city: cityCtrl.text.trim(),
              );
              Navigator.of(ctx).pop();
            },
            child: const Text('ذخیره'),
          ),
        ],
      ),
    );
  }
}

class _UnregisteredCard extends StatelessWidget {
  const _UnregisteredCard({required this.onRegisterTap});

  final VoidCallback onRegisterTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: GolestanColors.gold.withValues(alpha: 0.55),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: GolestanColors.primaryGreen.withValues(alpha: 0.12),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 68,
            height: 68,
            decoration: const BoxDecoration(
              color: GolestanColors.mintSurface,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.person_add_alt_1_rounded,
              color: GolestanColors.primaryGreen,
              size: 34,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'ثبت‌نام و عضویت در غدیریون',
            style: GolestanFonts.display(
              fontSize: 20,
              color: GolestanColors.darkGreen,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'برای پرداخت صدقه، شرکت در پویش اطعام غدیر، ثبت‌نام در کارگاه‌ها و دریافت کد پیگیری، ابتدا حساب کاربری خود را با شماره تماس تاییدشده بسازید.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              color: GolestanColors.textSecondary,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onRegisterTap,
              icon: const Icon(Icons.verified_user_rounded),
              label: const Text('ثبت‌نام و تایید شماره تماس'),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
  });

  final String title;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: GolestanColors.primaryGreen, size: 24),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                color: GolestanColors.textSecondary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w800,
                color: GolestanColors.darkGreen,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
