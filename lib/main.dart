import 'dart:ffi';
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

void abort() => DynamicLibrary.process()
    .lookupFunction<Void Function(), void Function()>('abort')();

Future<void> main(List<String> args) async {
  await SentryFlutter.init((options) {
    options.dsn = Platform.environment['SENTRY_DSN'];
    options.debug = true;
  }, appRunner: () => runApp(const MainApp()));
  if (args.contains('crash')) {
    abort();
  }
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: Center(
          child: ElevatedButton(onPressed: abort, child: Text('Abort')),
        ),
      ),
    );
  }
}
