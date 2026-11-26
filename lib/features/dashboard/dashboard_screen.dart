import 'package:material_ui/material_ui.dart';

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
    );
  }
}
