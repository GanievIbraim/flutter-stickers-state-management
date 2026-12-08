import 'package:flutter/material.dart';
import 'package:flutter_redux/flutter_redux.dart';
import 'package:redux/redux.dart';

import 'states/_states.dart';
import 'ui/_ui.dart';
import 'ui_kit/_ui_kit.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _store = Store<StickerState>(
    stickerReducer,
    initialState: StickerState.initial(),
    distinct: true,
  );

  @override
  void dispose() {
    _store.teardown();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StoreProvider<StickerState>(
      store: _store,
      child: StoreConnector<StickerState, bool>(
        converter: (store) => store.state.light,
        distinct: true,
        builder: (_, light) => MaterialApp(
          title: 'Sunny Stickers',
          theme: light ? AppTheme.lightTheme : AppTheme.darkTheme,
          home: const HomeScreen(),
        ),
      ),
    );
  }
}
