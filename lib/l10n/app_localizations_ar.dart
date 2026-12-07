// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'أخبار';

  @override
  String get home => 'الرئيسية';

  @override
  String get newsApp => 'تطبيق الأخبار';

  @override
  String get goToHome => 'العودة إلى الرئيسية';

  @override
  String get homeGreeting => 'صباح الخير';

  @override
  String get homeSubtitle => 'إليك بعض الأخبار';

  @override
  String get theme => 'المظهر';

  @override
  String get dark => 'داكن';

  @override
  String get light => 'فاتح';

  @override
  String get language => 'اللغة';

  @override
  String get english => 'الإنجليزية';

  @override
  String get arabic => 'العربية';

  @override
  String get searchHint => 'ابحث عن الأخبار';

  @override
  String get searchPrompt => 'اكتب واضغط على بحث';

  @override
  String get noSearchResults => 'لا توجد نتائج';

  @override
  String get articleLinkUnavailable => 'رابط المقال غير متاح';

  @override
  String get viewFullArticle => 'عرض المقال كاملًا';

  @override
  String categoryName(String category) {
    String _temp0 = intl.Intl.selectLogic(
      category,
      {
        'general': 'عام',
        'business': 'أعمال',
        'sports': 'رياضة',
        'technology': 'تكنولوجيا',
        'health': 'صحة',
        'science': 'علوم',
        'entertainment': 'ترفيه',
        'other': '$category',
      },
    );
    return '$_temp0';
  }

  @override
  String byline(String author) {
    return 'بقلم: $author';
  }

  @override
  String get unknownSource => 'غير معروف';

  @override
  String get genericError => 'حدث خطأ ما';

  @override
  String get webViewTitle => 'الأخبار';

  @override
  String get categoryGeneral => 'عام';

  @override
  String get categoryBusiness => 'الأعمال';

  @override
  String get categorySports => 'الرياضة';

  @override
  String get categoryTechnology => 'التكنولوجيا';

  @override
  String get categoryEntertainment => 'الترفيه';

  @override
  String get categoryHealth => 'الصحة';

  @override
  String get categoryScience => 'العلوم';
}
