import 'package:flutter/material.dart';
import '../models/app_models.dart';
import '../theme/app_theme.dart';

class MockData {
  MockData._();

  static const String appTitle = 'گلستان غدیر';
  static const String appSubtitle = '(غدیریون)';
  static const String slogan = 'خدمت • همدلی • امید';

  static const String phoneDisplay = '۰۹۱۶ ۱۲۳ ۴۵۶۷';
  static const String phoneRaw = '09161234567';
  static const String address = 'اهواز، خیابان گلستان، پلاک ۱۲';
  static const String socialHandle = '@GolestanGhadir';

  static final List<ActivityItem> activities = [
    const ActivityItem(
      id: 'a1',
      title: 'اردوی جهادی سلامت در مناطق محروم',
      date: '۱۴۰۵/۰۷/۲۵',
      location: 'روستاهای بخش غیزانیه، اهواز',
      category: ActivityCategory.medical,
      summary: 'ویزیت رایگان، توزیع دارو و خدمات دندانپزشکی سیار.',
      details:
          'در این اردوی جهادی، تیم پزشکان عمومی، متخصص اطفال و دندانپزشکان داوطلب گروه جهادی گلستان غدیر با استقرار در سه روستای کم‌برخوردار، به بیش از ۳۲۰ بیمار خدمات رایگان درمانی و دارویی ارائه کردند.',
      icon: Icons.medical_services_rounded,
      accentColor: Color(0xFF157F40),
      volunteersCount: 28,
    ),
    const ActivityItem(
      id: 'a2',
      title: 'توزیع بسته‌های معیشتی',
      date: '۱۴۰۵/۰۷/۱۰',
      location: 'مناطق حاشیه شهر اهواز',
      category: ActivityCategory.livelihood,
      summary: 'تهیه و توزیع ۲۰۰ بسته ارزاق میان خانواده‌های نیازمند.',
      details:
          'به همت خیرین و مشارکت‌های مردمی در طرح صدقه اول ماه، ۲۰۰ بسته معیشتی شامل برنج، روغن، حبوبات، ماکارونی و اقلام ضروری تهیه و با حفظ کرامت میان خانواده‌های شناسایی‌شده توزیع گردید.',
      icon: Icons.inventory_2_rounded,
      accentColor: Color(0xFF2B8A4E),
      volunteersCount: 19,
    ),
    const ActivityItem(
      id: 'a3',
      title: 'کارگاه سواد رسانه‌ای',
      date: '۱۴۰۵/۰۶/۲۸',
      location: 'فرهنگسرای غدیر، اهواز',
      category: ActivityCategory.cultural,
      summary: 'آموزش تشخیص اخبار جعلی و امنیت در فضای مجازی.',
      details:
          'کارگاه تخصصی سواد رسانه‌ای با حضور نوجوانان، جوانان و فعالان فرهنگی برگزار شد. در این نشست، اصول تحلیل پیام‌های شبکه‌های اجتماعی، پیشگیری از فیشینگ و تولید محتوای اثرگذار آموزش داده شد.',
      icon: Icons.security_rounded,
      accentColor: Color(0xFF1D6FA5),
      volunteersCount: 12,
    ),
    const ActivityItem(
      id: 'a4',
      title: 'پویش کاشت گل',
      date: '۱۴۰۵/۰۶/۱۵',
      location: 'بوستان‌ها و مساجد محله گلستان',
      category: ActivityCategory.cultural,
      summary: 'کاشت ۵۰۰ نهال و گل به نیت شادی دل‌ها و طراوت شهر.',
      details:
          'اعضای نوجوان و جوان گروه غدیریون در یک برنامه جمعی و خانوادگی، بیش از ۵۰۰ بوته گل و نهال را در حیاط مساجد و معابر محله کاشتند تا نماد سرسبزی و امید در محله باشد.',
      icon: Icons.local_florist_rounded,
      accentColor: Color(0xFF2E9A4E),
      volunteersCount: 45,
    ),
    const ActivityItem(
      id: 'a5',
      title: 'جشن بزرگ غدیر',
      date: '۱۴۰۵/۰۶/۰۱',
      location: 'بلوار ساحلی، اهواز',
      category: ActivityCategory.cultural,
      summary: 'اجتماع مردمی عید ولایت همراه با ایستگاه‌های صلواتی و اطعام.',
      details:
          'جشن بزرگ عید غدیر خم با برپایی ۱۲ موکب فرهنگی، ایستگاه نقاشی کودکان، اجرای سرود گروهی و توزیع کیک و شربت با حضور پرشور خانواده‌ها برگزار شد.',
      icon: Icons.celebration_rounded,
      accentColor: Color(0xFFC5961B),
      volunteersCount: 80,
    ),
  ];

  static final List<NewsItem> news = [
    const NewsItem(
      id: 'n1',
      title: 'برگزاری پویش بزرگ اطعام غدیر',
      date: '۱۴۰۵/۰۷/۲۰',
      tag: 'اطلاعیه ویژه',
      summary: 'آغاز ثبت نذر و مشارکت مردمی برای طبخ ۵۰۰۰ پرس غذای گرم.',
      body:
          'مجموعه فرهنگی جهادی گلستان غدیر (غدیریون) هم‌زمان با ایام پیش رو، پویش بزرگ اطعام غدیر را با هدف طبخ و توزیع ۵۰۰۰ پرس غذای گرم در مناطق کم‌برخوردار آغاز کرد. علاقه‌مندان می‌توانند از بخش «اطعام غدیر» در طبخ غذا یا تأمین اقلام مشارکت نمایند.',
      icon: Icons.restaurant_menu_rounded,
      accentColor: GolestanColors.primaryGreen,
    ),
    const NewsItem(
      id: 'n2',
      title: 'گزارش تصویری فعالیت‌های جهادی',
      date: '۱۴۰۵/۰۷/۱۵',
      tag: 'گزارش تصویری',
      summary: 'منتخب تصاویر پویش کاشت گل و توزیع بسته‌های معیشتی منتشر شد.',
      body:
          'گزارش تصویری فعالیت‌های شهریور و مهرماه گروه جهادی شامل پویش کاشت گل، بسته‌بندی اقلام معیشتی و حضور داوطلبان در مناطق حاشیه شهر در بخش گزارش تصویری اپلیکیشن در دسترس است.',
      icon: Icons.photo_library_rounded,
      accentColor: Color(0xFF28894B),
    ),
    const NewsItem(
      id: 'n3',
      title: 'اردوی سلامت در روستاهای محروم',
      date: '۱۴۰۵/۰۷/۱۰',
      tag: 'خدمات درمانی',
      summary: 'اعزام تیم جدید پزشکی و داروخانه سیار در پایان هفته جاری.',
      body:
          'به اطلاع پزشکان، پرستاران و دانشجویان رشته‌های علوم پزشکی می‌رساند اردوی جهادی سلامت پایان هفته جاری برگزار می‌شود. جهت هماهنگی و حضور در تیم درمانی می‌توانید از بخش ارتباط با ما پیام ارسال کنید.',
      icon: Icons.health_and_safety_rounded,
      accentColor: Color(0xFF1A739F),
    ),
    const NewsItem(
      id: 'n4',
      title: 'فراخوان جذب نیرو در گروه جهادی',
      date: '۱۴۰۵/۰۷/۰۵',
      tag: 'فراخوان',
      summary: 'دعوت از جوانان و متخصصان در بخش‌های فرهنگی، درمانی و رسانه.',
      body:
          'گروه جهادی گلستان غدیر (غدیریون) در کمیته‌های اجرایی، پشتیبانی، فرهنگی، رسانه و خدمات درمانی عضو جدید می‌پذیرد. اگر دغدغه خدمت‌رسانی و همدلی دارید، از بخش ارتباط با ما یا ثبت‌نام کارگاه‌ها به جمع ما بپیوندید.',
      icon: Icons.groups_rounded,
      accentColor: Color(0xFF9C7A19),
    ),
  ];

  static const List<MediaLesson> mediaLessons = [
    MediaLesson(
      id: 'm1',
      title: 'چگونه اخبار جعلی را تشخیص دهیم؟',
      durationMinutes: 6,
      description:
          'در این درس با ۵ نشانه اصلی خبرهای جعلی، بررسی منبع خبر، تاریخ انتشار و روش‌های راستی‌آزمایی تصاویر در شبکه‌های اجتماعی آشنا می‌شوید.',
      keyTakeaways: [
        'بررسی اعتبار منبع و تاریخ دقیق انتشار خبر',
        'توجه به تیترهای هیجانی و فاقد سند',
        'استفاده از جستجوی معکوس تصویر برای عکس‌های جنجالی',
        'عدم بازنشر اخبار تأییدنشده در گروه‌های خانوادگی',
      ],
      icon: Icons.fact_check_rounded,
    ),
    MediaLesson(
      id: 'm2',
      title: 'نکات امنیت در فضای مجازی',
      durationMinutes: 8,
      description:
          'آموزش گام‌به‌گام فعال‌سازی ورود دومرحله‌ای، ساخت رمز عبور امن، شناسایی لینک‌های فیشینگ و محافظت از حریم خصوصی در پیام‌رسان‌ها.',
      keyTakeaways: [
        'فعال‌سازی تأیید دومرحله‌ای در تمام پیام‌رسان‌ها',
        'باز نکردن لینک‌های ناشناس حتی از طرف مخاطبین هک‌شده',
        'بررسی نشست‌های فعال (Active Sessions) به صورت ماهانه',
      ],
      icon: Icons.verified_user_rounded,
    ),
    MediaLesson(
      id: 'm3',
      title: 'استفاده صحیح از شبکه‌های اجتماعی',
      durationMinutes: 7,
      description:
          'چگونه از فضای مجازی برای رشد فردی، کار فرهنگی اثرگذار و مدیریت زمان استفاده کنیم و از آسیب‌های روانی و اعتیاد دیجیتال دور بمانیم.',
      keyTakeaways: [
        'تنظیم محدودیت زمانی روزانه برای شبکه‌های اجتماعی',
        'انتخاب صفحات آموزشی و جهادی معتبر',
        'رعایت اخلاق رسانه‌ای در انتشار نظر و محتوا',
      ],
      icon: Icons.share_rounded,
    ),
  ];

  static const List<EtamOption> etamOptions = [
    EtamOption(
      id: 'e1',
      title: 'معرفی طرح و اهداف',
      subtitle: 'آشنایی با چشم‌انداز پویش اطعام غدیر',
      description:
          'پویش اطعام غدیر با هدف احیای سنت حسنه اطعام علوی، ایجاد همدلی اجتماعی و تأمین غذای گرم برای خانواده‌های کم‌برخوردار و کارگران زحمتکش برگزار می‌شود.',
      icon: Icons.campaign_rounded,
      iconColor: Color(0xFF157F40),
    ),
    EtamOption(
      id: 'e2',
      title: 'پخت و تهیه غذا',
      subtitle: 'مشارکت در طبخ و بسته‌بندی غذای گرم',
      description:
          'می‌توانید به صورت حضوری در آشپزخانه مرکزی گروه غدیریون شرکت کنید یا هزینه یک یا چند پرس غذای گرم را تقبل نمایید.',
      icon: Icons.soup_kitchen_rounded,
      iconColor: Color(0xFF28894B),
    ),
    EtamOption(
      id: 'e3',
      title: 'پویش کاشت گل',
      subtitle: 'زیباسازی محله به یاد عید غدیر',
      description:
          'در کنار اطعام، توزیع نهال و گلدان‌های زینتی میان شهروندان و کاشت گل در معابر برای ترویج فرهنگ سرسبزی انجام می‌شود.',
      icon: Icons.local_florist_rounded,
      iconColor: Color(0xFFE07A1F),
    ),
    EtamOption(
      id: 'e4',
      title: 'پخت کیک غدیر',
      subtitle: 'ایستگاه‌های شادمانی و پذیرایی مردمی',
      description:
          'پخت و توزیع کیک‌های مناسبتی عید غدیر در ایستگاه‌های فرهنگی و محلات مختلف شهر با مشارکت بانوان جهادی.',
      icon: Icons.cake_rounded,
      iconColor: Color(0xFFC58B17),
    ),
    EtamOption(
      id: 'e5',
      title: 'نذر و مشارکت',
      subtitle: 'ثبت نذر نقدی یا غیرنقدی (برنج، روغن، گوشت)',
      description:
          'امکان ثبت نذر مستقیم جهت تأمین اقلام اولیه پخت غذا یا واریز مبلغ دلخواه برای خرید مایحتاج آشپزخانه.',
      icon: Icons.favorite_rounded,
      iconColor: Color(0xFFD9383A),
    ),
  ];

  static const List<ProgramEvent> programs = [
    ProgramEvent(
      id: 'p1',
      title: 'پخت و توزیع ۵۰۰ پرس غذای گرم',
      dayAndTime: 'پنج‌شنبه • ساعت ۱۰:۰۰ صبح',
      place: 'حسینیه گلستان غدیر، اهواز',
      type: 'اطعام غدیر',
      isUpcoming: true,
    ),
    ProgramEvent(
      id: 'p2',
      title: 'کارگاه حضوری سواد رسانه‌ای و امنیت سایبری',
      dayAndTime: 'جمعه • ساعت ۱۶:۳۰',
      place: 'فرهنگسرای غدیر، سالن اندیشه',
      type: 'فرهنگی',
      isUpcoming: true,
    ),
    ProgramEvent(
      id: 'p3',
      title: 'اعزام اردوی جهادی سلامت و داروخانه سیار',
      dayAndTime: 'جمعه آینده • ساعت ۰۷:۰۰ صبح',
      place: 'بخش غیزانیه، روستاهای اطراف',
      type: 'درمانی',
      isUpcoming: true,
    ),
    ProgramEvent(
      id: 'p4',
      title: 'بسته‌بندی سبدهای معیشتی اول ماه',
      dayAndTime: 'اول هر ماه • ساعت ۱۷:۰۰',
      place: 'پایگاه مرکزی غدیریون',
      type: 'معیشتی',
      isUpcoming: false,
    ),
  ];

  static const List<int> sadaqahPresets = [50000, 100000, 200000];

  static const List<Map<String, String>> homeSliderBanners = [
    {
      'title': 'پویش اطعام غدیر',
      'subtitle': 'با هم سفره مهربانی بچینیم...',
      'badge': 'پویش فعال',
    },
    {
      'title': 'صدقه اول ماه',
      'subtitle': 'با نیت خیر، دل‌ها را شاد کنیم...',
      'badge': 'حمایت مستمر',
    },
    {
      'title': 'اردوی جهادی سلامت',
      'subtitle': 'خدمات پزشکی رایگان در مناطق محروم',
      'badge': 'خدمت‌رسانی',
    },
    {
      'title': 'کارگاه سواد رسانه‌ای',
      'subtitle': 'آگاهانه در فضای مجازی باشیم',
      'badge': 'آموزشی',
    },
  ];
}
