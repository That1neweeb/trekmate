import 'package:material_ui/material_ui.dart';
import 'package:trekmate/bottom_navbar.dart';

class Dashboard extends StatefulWidget {
  const new({super.key});
  @override
  State<StatefulWidget> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("TrekMate"),
      ),
      bottomNavigationBar: BottomNavbar(),
    );
  }
}
