import 'package:material_ui/material_ui.dart';
import 'package:trekmate/app_shell.dart';

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => AppShell(),
      },
    );
  }
}
