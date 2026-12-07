// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'News App';

  @override
  String get home => 'Home';

  @override
  String get newsApp => 'News App';

  @override
  String get goToHome => 'Go To Home';

  @override
  String get homeGreeting => 'Good morning';

  @override
  String get homeSubtitle => 'Here is some news for you';

  @override
  String get theme => 'Theme';

  @override
  String get dark => 'Dark';

  @override
  String get light => 'Light';

  @override
  String get language => 'Language';

  @override
  String get english => 'English';

  @override
  String get arabic => 'Arabic';

  @override
  String get searchHint => 'Search for news';

  @override
  String get searchPrompt => 'Type and press search';

  @override
  String get noSearchResults => 'No results found';

  @override
  String get articleLinkUnavailable => 'Article link is unavailable';

  @override
  String get viewFullArticle => 'View Full Article';

  @override
  String categoryName(String category) {
    String _temp0 = intl.Intl.selectLogic(
      category,
      {
        'general': 'General',
        'business': 'Business',
        'sports': 'Sports',
        'technology': 'Technology',
        'health': 'Health',
        'science': 'Science',
        'entertainment': 'Entertainment',
        'other': '$category',
      },
    );
    return '$_temp0';
  }

  @override
  String byline(String author) {
    return 'By: $author';
  }

  @override
  String get unknownSource => 'Unknown';

  @override
  String get genericError => 'Something went wrong';

  @override
  String get webViewTitle => 'News';

  @override
  String get categoryGeneral => 'General';

  @override
  String get categoryBusiness => 'Business';

  @override
  String get categorySports => 'Sports';

  @override
  String get categoryTechnology => 'Technology';

  @override
  String get categoryEntertainment => 'Entertainment';

  @override
  String get categoryHealth => 'Health';

  @override
  String get categoryScience => 'Science';
}
