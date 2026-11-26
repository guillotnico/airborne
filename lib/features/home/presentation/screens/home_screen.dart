import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/ui/widgets/centered_loader.dart';
import '../../../../core/ui/widgets/error_message_view.dart';
import '../providers/home_providers.dart';
import '../widgets/home_welcome_view.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final welcome = ref.watch(homeWelcomeProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('airborne'),
      ),
      body: welcome.when(
        data: (message) => HomeWelcomeView(message: message),
        loading: () => const CenteredLoader(),
        error: (error, _) => ErrorMessageView(
          message: 'Une erreur est survenue : $error',
          onRetry: () => ref.invalidate(homeWelcomeProvider),
        ),
      ),
    );
  }
}
