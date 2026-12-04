import 'package:material_ui/material_ui.dart';
import 'package:news/shared/theme/app_theme.dart';

class LoadingIndactor extends StatelessWidget {
  const LoadingIndactor({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(color: AppTheme.white),
    );
  }
}
