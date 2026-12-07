import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news/shared/theme/app_theme.dart';

class CustomDropDownButton extends StatelessWidget {
  final String assetName;
  final String hintText;
  final List<String> options;
  final String? selectedOption;
  final ValueChanged<String?>? onChanged;
  const CustomDropDownButton({
    super.key,
    required this.assetName,
    required this.hintText,
    required this.options,
    this.selectedOption,
    this.onChanged,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: [
          Row(
            children: [
              SvgPicture.asset(
                assetName,
                width: 24.0,
                height: 24.0,
              ),
              const SizedBox(width: 8.0),
              Text(
                hintText,
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  color: AppTheme.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8.0),
          DropdownButtonFormField<String>(
            key: ValueKey(selectedOption),
            dropdownColor: AppTheme.black,
            iconEnabledColor: AppTheme.white,
            initialValue: selectedOption,
            style: Theme.of(context).textTheme.headlineMedium
                ?.copyWith(color: AppTheme.white),
            items: options
                .map(
                  (option) => DropdownMenuItem<String>(
                    value: option,
                    child: Text(option),
                  ),
                )
                .toList(),
            onChanged: onChanged,
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 12.0,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.0),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.0),
                borderSide: const BorderSide(color: AppTheme.white),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.0),
                borderSide: const BorderSide(color: AppTheme.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
