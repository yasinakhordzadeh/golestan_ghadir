import 'dart:async';
import 'dart:math';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

/// آواتارهای پیش‌فرض برای انتخاب سریع بدون نیاز به گالری
const List<({IconData icon, Color color})> presetAvatars = [
  (icon: Icons.person_rounded, color: GolestanColors.primaryGreen),
  (icon: Icons.mosque_rounded, color: Color(0xFF0A5424)),
  (icon: Icons.volunteer_activism_rounded, color: Color(0xFFD08B17)),
  (icon: Icons.local_florist_rounded, color: Color(0xFF28964D)),
  (icon: Icons.auto_awesome_rounded, color: Color(0xFF1C759C)),
  (icon: Icons.handshake_rounded, color: Color(0xFF8E5B13)),
];

/// ویجت نمایش تصویر یا آواتار پروفایل کاربر
class UserAvatarWidget extends StatelessWidget {
  const UserAvatarWidget({
    super.key,
    required this.avatarBytes,
    required this.avatarIndex,
    this.radius = 34,
  });

  final Uint8List? avatarBytes;
  final int avatarIndex;
  final double radius;

  @override
  Widget build(BuildContext context) {
    if (avatarBytes != null) {
      return CircleAvatar(
        radius: radius,
        backgroundColor: GolestanColors.mintSurface,
        backgroundImage: MemoryImage(avatarBytes!),
      );
    }
    final preset = presetAvatars[avatarIndex % presetAvatars.length];
    return CircleAvatar(
      radius: radius,
      backgroundColor: preset.color.withValues(alpha: 0.14),
      child: Icon(
        preset.icon,
        size: radius * 0.95,
        color: preset.color,
      ),
    );
  }
}

/// تبدیل ارقام فارسی/عربی به انگلیسی برای اعتبارسنجی شماره تماس و کد تایید
String normalizeDigits(String input) {
  const fa = ['۰', '۱', '۲', '۳', '۴', '۵', '۶', '۷', '۸', '۹'];
  const ar = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
  var out = input;
  for (var i = 0; i < 10; i++) {
    out = out.replaceAll(fa[i], '$i').replaceAll(ar[i], '$i');
  }
  return out;
}

/// بررسی ثبت‌نام کاربر پیش از پرداخت یا ثبت‌نام در پویش/کارگاه
Future<bool> ensureRegistered(
  BuildContext context, {
  String actionTitle = 'مشارکت و ثبت‌نام',
}) async {
  final appState = AppStateScope.of(context);
  if (appState.isRegistered) return true;

  final goRegister = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      contentPadding: const EdgeInsets.fromLTRB(22, 24, 22, 18),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 62,
            height: 62,
            decoration: BoxDecoration(
              color: GolestanColors.mintSurface,
              shape: BoxShape.circle,
              border: Border.all(
                color: GolestanColors.primaryGreen.withValues(alpha: 0.25),
              ),
            ),
            child: const Icon(
              Icons.person_add_alt_1_rounded,
              color: GolestanColors.primaryGreen,
              size: 32,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'ثبت‌نام در گلستان غدیر',
            textAlign: TextAlign.center,
            style: GolestanFonts.display(
              fontSize: 20,
              color: GolestanColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'برای $actionTitle ابتدا باید حساب کاربری خود را ایجاد کرده و شماره تماس را تایید کنید.',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13.5,
              color: GolestanColors.textSecondary,
              height: 1.55,
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.of(ctx).pop(false),
                  child: const Text('انصراف'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => Navigator.of(ctx).pop(true),
                  child: const Text('ثبت‌نام'),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );

  if (goRegister != true || !context.mounted) return false;

  final registered = await Navigator.of(context).push<bool>(
    MaterialPageRoute(builder: (_) => const AuthScreen()),
  );
  return registered == true;
}

/// صفحه ثبت‌نام و تایید شماره تماس با کد پیامکی (OTP) و انتخاب عکس پروفایل
class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _cityController = TextEditingController(
    text: 'اهواز، خوزستان',
  );
  final TextEditingController _otpController = TextEditingController();

  Uint8List? _selectedAvatarBytes;
  int _selectedAvatarIndex = 0;

  bool _otpStep = false;
  String _generatedOtp = '';
  int _resendSeconds = 0;
  Timer? _countdownTimer;

  @override
  void dispose() {
    _countdownTimer?.cancel();
    _nameController.dispose();
    _phoneController.dispose();
    _cityController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  Future<void> _pickGalleryImage() async {
    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 512,
        imageQuality: 82,
      );
      if (picked != null) {
        final bytes = await picked.readAsBytes();
        if (!mounted) return;
        setState(() => _selectedAvatarBytes = bytes);
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('دسترسی به گالری در این دستگاه امکان‌پذیر نشد.'),
        ),
      );
    }
  }

  void _sendOtp() {
    final name = _nameController.text.trim();
    final phone = normalizeDigits(_phoneController.text.trim()).replaceAll(
      RegExp(r'\s+'),
      '',
    );

    if (name.length < 3) {
      _showError('لطفاً نام و نام خانوادگی خود را کامل وارد کنید.');
      return;
    }
    if (!RegExp(r'^09\d{9}$').hasMatch(phone)) {
      _showError('شماره تماس باید ۱۱ رقم و با ۰۹ شروع شود (مثلاً ۰۹۱۶۱۲۳۴۵۶۷).');
      return;
    }

    final code = (1000 + Random().nextInt(9000)).toString();
    _startResendTimer();
    setState(() {
      _generatedOtp = code;
      _otpStep = true;
      _otpController.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 6),
        backgroundColor: GolestanColors.darkGreen,
        content: Text(
          'کد تایید پیامکی شما: ${toPersianDigits(code)}',
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
    );
  }

  void _startResendTimer() {
    _countdownTimer?.cancel();
    setState(() => _resendSeconds = 60);
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      if (_resendSeconds <= 1) {
        t.cancel();
        setState(() => _resendSeconds = 0);
      } else {
        setState(() => _resendSeconds--);
      }
    });
  }

  void _verifyOtpAndComplete() {
    final entered = normalizeDigits(_otpController.text.trim());
    if (entered != _generatedOtp) {
      _showError('کد تایید واردشده صحیح نیست. لطفاً دوباره بررسی کنید.');
      return;
    }

    final phone = toPersianDigits(
      normalizeDigits(_phoneController.text.trim()).replaceAll(
        RegExp(r'\s+'),
        '',
      ),
    );

    AppStateScope.of(context).completeRegistration(
      name: _nameController.text.trim(),
      phone: phone,
      city: _cityController.text.trim(),
      avatar: _selectedAvatarBytes,
      avatarIndex: _selectedAvatarIndex,
    );

    Navigator.of(context).pop(true);
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          GolestanSubPageHeader(
            title: _otpStep ? 'تایید شماره تماس' : 'ثبت‌نام در گلستان غدیر',
            subtitle: _otpStep
                ? 'کد ۴ رقمی ارسال‌شده را وارد کنید'
                : 'ایجاد حساب کاربری برای مشارکت در پویش‌ها و کارگاه‌ها',
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (!_otpStep) ...[
                  // بخش انتخاب عکس پروفایل یا آواتار
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          GestureDetector(
                            onTap: _pickGalleryImage,
                            child: Stack(
                              alignment: Alignment.bottomLeft,
                              children: [
                                UserAvatarWidget(
                                  avatarBytes: _selectedAvatarBytes,
                                  avatarIndex: _selectedAvatarIndex,
                                  radius: 44,
                                ),
                                Container(
                                  padding: const EdgeInsets.all(7),
                                  decoration: BoxDecoration(
                                    color: GolestanColors.primaryGreen,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 2,
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.camera_alt_rounded,
                                    color: Colors.white,
                                    size: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          TextButton.icon(
                            onPressed: _pickGalleryImage,
                            icon: const Icon(Icons.photo_library_rounded),
                            label: const Text('انتخاب عکس از گالری'),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'یا یکی از نشان‌های زیر را انتخاب کنید:',
                            style: TextStyle(
                              fontSize: 12,
                              color: GolestanColors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 10,
                            children: List.generate(presetAvatars.length, (i) {
                              final item = presetAvatars[i];
                              final selected = _selectedAvatarBytes == null &&
                                  _selectedAvatarIndex == i;
                              return GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _selectedAvatarBytes = null;
                                    _selectedAvatarIndex = i;
                                  });
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(2.5),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: selected
                                          ? GolestanColors.primaryGreen
                                          : Colors.transparent,
                                      width: 2,
                                    ),
                                  ),
                                  child: CircleAvatar(
                                    radius: 20,
                                    backgroundColor:
                                        item.color.withValues(alpha: 0.14),
                                    child: Icon(
                                      item.icon,
                                      color: item.color,
                                      size: 20,
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'مشخصات فردی',
                            style: GolestanFonts.display(
                              fontSize: 18,
                              color: GolestanColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            controller: _nameController,
                            textInputAction: TextInputAction.next,
                            decoration: const InputDecoration(
                              labelText: 'نام و نام خانوادگی *',
                              hintText: 'مثلاً علی رضایی',
                              prefixIcon: Icon(Icons.person_rounded),
                            ),
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            controller: _phoneController,
                            keyboardType: TextInputType.phone,
                            textInputAction: TextInputAction.next,
                            decoration: const InputDecoration(
                              labelText: 'شماره تماس (موبایل) *',
                              hintText: '۰۹۱۶۱۲۳۴۵۶۷',
                              prefixIcon: Icon(Icons.phone_android_rounded),
                            ),
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            controller: _cityController,
                            decoration: const InputDecoration(
                              labelText: 'شهر / محله',
                              hintText: 'اهواز، خوزستان',
                              prefixIcon: Icon(Icons.location_on_rounded),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _sendOtp,
                      icon: const Icon(Icons.sms_rounded),
                      label: const Text('ارسال کد تایید پیامکی'),
                    ),
                  ),
                ] else ...[
                  // مرحله دوم: ورود کد تایید
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: const BoxDecoration(
                              color: GolestanColors.mintSurface,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.mark_email_read_rounded,
                              color: GolestanColors.primaryGreen,
                              size: 36,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'کد تایید به شماره ${toPersianDigits(_phoneController.text.trim())} ارسال شد',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 10),
                          // نمایش کد شبیه‌سازی‌شده تا زمان اتصال به پنل پیامک واقعی
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: GolestanColors.creamGold,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: GolestanColors.gold.withValues(
                                  alpha: 0.5,
                                ),
                              ),
                            ),
                            child: Text(
                              'کد تایید آزمایشی (شبیه‌سازی پیامک): ${toPersianDigits(_generatedOtp)}',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                                color: GolestanColors.darkGreen,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          TextField(
                            controller: _otpController,
                            keyboardType: TextInputType.number,
                            maxLength: 4,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 12,
                            ),
                            decoration: const InputDecoration(
                              labelText: 'کد ۴ رقمی تایید',
                              hintText: '----',
                              counterText: '',
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextButton(
                                onPressed: () =>
                                    setState(() => _otpStep = false),
                                child: const Text('ویرایش شماره'),
                              ),
                              TextButton(
                                onPressed: _resendSeconds == 0
                                    ? _sendOtp
                                    : null,
                                child: Text(
                                  _resendSeconds == 0
                                      ? 'ارسال مجدد کد'
                                      : 'ارسال مجدد (${toPersianDigits('$_resendSeconds')} ثانیه)',
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _verifyOtpAndComplete,
                      icon: const Icon(Icons.verified_user_rounded),
                      label: const Text('تایید و تکمیل ثبت‌نام'),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
