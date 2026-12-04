import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news/shared/theme/app_theme.dart';

class HomeDrawer extends StatelessWidget {
  final VoidCallback onHomePressed;
  const HomeDrawer({super.key, required this.onHomePressed});
  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final Size size = MediaQuery.sizeOf(context);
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
              'News App',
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
                  Text(
                    'Go To Home',
                    style: textTheme.headlineLarge,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
