import 'package:flutter/material.dart';

class ErrorIndactor extends StatelessWidget {
  const ErrorIndactor({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Something went wrong',
        style: Theme.of(context).textTheme.bodyLarge,
      ),
    );
  }
}
