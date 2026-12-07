import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news/home/view/widgets/custom_drop_down_button.dart';
import 'package:news/l10n/app_localizations.dart';
import 'package:news/shared/Language/language_cubit.dart';
import 'package:news/shared/theme/app_theme.dart';
import 'package:news/shared/theme/theme_cubit.dart';

class HomeDrawer extends StatelessWidget {
  final VoidCallback onHomePressed;
  const HomeDrawer({super.key, required this.onHomePressed});
  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final Size size = MediaQuery.sizeOf(context);
    final currenttheme = context.watch<ThemeCubit>().state;
    final currentLanguage = context.watch<LanguageCubit>().state;
    final l10n = AppLocalizations.of(context)!;
    return Container(
      width: size.width * 0.7,
      color: AppTheme.black,
      child: Column(
        children: [
          Container(
            height: size.height * 0.2,
            width: double.infinity,
            color: AppTheme.white,
            alignment: Alignment.center,
            child: Text(
              l10n.newsApp,
              style: textTheme.titleMedium,
            ),
          ),
          const SizedBox(height: 16.0),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: GestureDetector(
              onTap: () {
                onHomePressed();
                Navigator.of(context).pop();
              },
              child: Row(
                children: [
                  SvgPicture.asset(
                    'asset/icons/Home 1.svg',
                    width: 24.0,
                    height: 24.0,
                  ),
                  const SizedBox(width: 8.0),
                  Expanded(
                    child: Text(
                      l10n.goToHome,
                      style: currenttheme == ThemeMode.dark
                          ? textTheme.headlineLarge
                          : textTheme.headlineLarge?.copyWith(
                              color: AppTheme.white,
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const Divider(
            color: AppTheme.white,
            thickness: 1.0,
            endIndent: 16.0,
            indent: 16.0,
          ),
          const SizedBox(height: 24.0),
          CustomDropDownButton(
            assetName: 'asset/icons/Theme.svg',
            hintText: l10n.theme,
            options: [l10n.light, l10n.dark],
            selectedOption: currenttheme == ThemeMode.light
                ? l10n.light
                : l10n.dark,
            onChanged: (String? value) {
              if (value == null) return;
              context.read<ThemeCubit>().changeTheme(
                value == l10n.light ? ThemeMode.light : ThemeMode.dark,
              );
            },
          ),
          const SizedBox(height: 24.0),
          const Divider(
            color: AppTheme.white,
            thickness: 1.0,
            endIndent: 16.0,
            indent: 16.0,
          ),
          const SizedBox(height: 24.0),
          CustomDropDownButton(
            key: ValueKey(currentLanguage.languageCode),
            assetName: 'asset/icons/Language.svg',
            hintText: l10n.language,
            options: [l10n.english, l10n.arabic],
            // Use the current language as the selected option
            selectedOption: currentLanguage.languageCode == 'en'
                ? l10n.english
                : l10n.arabic,
            onChanged: (String? value) {
              if (value == null) return;
              context.read<LanguageCubit>().changeLanguage(
                value == l10n.english ? const Locale('en') : const Locale('ar'),
              );
            },
          ),
        ],
      ),
    );
  }
}
