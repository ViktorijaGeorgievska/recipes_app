import 'package:material_ui/material_ui.dart';

class ErrorMessage extends StatelessWidget {
  final VoidCallback onRetry;

  const ErrorMessage({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.wifi_off, size: 48, color: Colors.black38),
          const SizedBox(height: 12),
          const Text('Could not load the data'),
          const SizedBox(height: 12),
          FilledButton(onPressed: onRetry, child: const Text('Try again')),
        ],
      ),
    );
  }
}
