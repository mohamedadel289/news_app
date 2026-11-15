import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:news/app_theme.dart';

class HomeDrawer extends StatelessWidget {
  VoidCallback onHomePressed;
  HomeDrawer({required this.onHomePressed});
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    Size size = MediaQuery.sizeOf(context);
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
          SizedBox(height: 16.0),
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
                  SizedBox(width: 8.0),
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
