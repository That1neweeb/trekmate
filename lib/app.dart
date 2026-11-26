import 'package:material_ui/material_ui.dart';
import 'package:trekmate/features/dashboard/dashboard_screen.dart';

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Dashboard());
  }
}
