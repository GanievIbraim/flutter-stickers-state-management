import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'states/_states.dart';
import 'ui/_ui.dart';
import 'ui_kit/_ui_kit.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      child: Consumer(
        builder: (context, ref, child) {
          final light = ref.watch(stickerProvider.select((state) => state.light));
          return MaterialApp(
            title: 'Sunny Stickers',
            theme: light ? AppTheme.lightTheme : AppTheme.darkTheme,
            home: child,
          );
        },
        child: const HomeScreen(),
      ),
    );
  }
}
