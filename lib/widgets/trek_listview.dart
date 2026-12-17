import 'package:material_ui/material_ui.dart';
import 'package:trekmate/models/trek.dart';

class TrekListview extends StatelessWidget {
  const TrekListview({super.key, required this.trekLst});

  final List<Trek> trekLst;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        itemBuilder: (BuildContext context, int index) {
          return ListTile(
            leading: ClipRRect(
              child: Image.asset(trekLst[index].imageUrl),
            ),
            title: Text(
              trekLst[index].name,
              style: TextStyle(fontSize: 16, fontWeight: .bold),
            ),
            subtitle: Column(
              children: [
                Text(
                  '''Location: ${trekLst[index].location} \n
                Difficulty: ${trekLst[index].diff}  \n
                Altitude: ${trekLst[index].altitude} 
                ''',
                  style: TextStyle(
                    fontSize: 14,
                  ),
                ),
                SizedBox(
                  height: 2,
                ),
                ElevatedButton(
                  onPressed: () {
                    // navigation logic
                  },
                  child: Text("Create Plan"),
                ),
              ],
            ),
          );
        },
        separatorBuilder: (BuildContext context, int index) {
          return SizedBox(
            height: 10,
          );
        },
        itemCount: trekLst.length,
      ),
    );
  }
}
