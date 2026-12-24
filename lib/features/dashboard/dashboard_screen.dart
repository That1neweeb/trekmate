import 'package:material_ui/material_ui.dart';
import 'package:trekmate/models/trek.dart';
import 'package:trekmate/widgets/trek_listview.dart';

class Dashboard extends StatefulWidget {
  const new({super.key});
  @override
  State<StatefulWidget> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  final List<Trek> trekLst = [
    Trek(
      name: 'Test data',
      location: 'Test',
      diff: Difficulty.easy,
      altitude: '1000',
      imageUrl: 'assests/images/image.png',
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("TrekMate"),
      ),
      body: Column(
        children: [
          trekLst.isEmpty
              ? Text("No Trekking Locations")
              : TrekListview(trekLst: trekLst),
        ],
      ),
    );
  }
}
