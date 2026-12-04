import 'package:material_ui/material_ui.dart';

class ErrorIndactor extends StatelessWidget {
  final String errorMessage;
  const ErrorIndactor([this.errorMessage = 'Something went wrong']);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        errorMessage,
        style: Theme.of(context).textTheme.bodyLarge,
      ),
    );
  }
}
