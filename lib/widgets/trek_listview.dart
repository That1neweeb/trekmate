import 'package:material_ui/material_ui.dart';
import 'package:trekmate/features/create_trek/create_trek_screen.dart';
import 'package:trekmate/models/trek.dart';
import 'package:trekmate/widgets/custom_elevatedbutton_widget.dart';
import 'package:trekmate/widgets/h1_text.dart';
import 'package:trekmate/widgets/h2_text.dart';

class TrekListview extends StatelessWidget {
  const TrekListview({super.key, required this.trekLst});
  final List<Trek> trekLst;
  static const _gap = SizedBox(
    height: 20,
  );

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        itemCount: trekLst.length,
        separatorBuilder: (context, index) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final trek = trekLst[index];

          return Container(
            margin: const EdgeInsets.all(15),
            height: 200,
            decoration: BoxDecoration(
              color: const Color.fromRGBO(234, 234, 234, 1),
              borderRadius: BorderRadius.circular(15),
            ),
            clipBehavior: Clip.antiAlias,
            child: Row(
              children: [
                // Image
                SizedBox(
                  width: 150,
                  height: double.infinity,
                  child: Image.asset(
                    trek.imageUrl,
                    fit: BoxFit.cover,
                  ),
                ),

                // Trek information
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        H1Text(text: trek.name),
                        _gap,
                        H2Text(text: "Location: ${trek.location}"),
                        H2Text(text: "Difficulty: ${trek.diff.name}"),
                        H2Text(text: "Altitude: ${trek.altitude}"),
                        _gap,
                        CustomElevatedbuttonWidget(
                          function: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => CreateTrekScreen(
                                  trekDetails: trekLst[index],
                                ),
                              ),
                            );
                          },
                          buttonLabel: ' Create Plan',
                          buttonHeight: 25,
                          buttonWidth: 150,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
