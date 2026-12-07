import 'package:material_ui/material_ui.dart';
import 'package:trekmate/features/auth/register_screen_view.dart';

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RegisterScreenView(),
    );
  }
}
