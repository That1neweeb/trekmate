import 'package:material_ui/material_ui.dart';
import 'package:trekmate/features/create_trek/create_trek_viewmodel.dart';
import 'package:trekmate/widgets/datepicker_widget.dart';

class CreateTrekScreen extends StatefulWidget {
  const CreateTrekScreen({
    super.key,
  });

  @override
  State<CreateTrekScreen> createState() => _CreateTrekScreenState();
}

class _CreateTrekScreenState extends State<CreateTrekScreen> {
  final _gap = SizedBox(height: 12);
  final CreateTrekViewmodel createTrekViewmodel = CreateTrekViewmodel();

  // Date picker handling
  Future<void> selectDate({required bool isStart}) async {
    final picked = await showDatePicker(
      context: context,
      firstDate: isStart
          ? createTrekViewmodel.startDate ?? DateTime.now()
          : createTrekViewmodel.startDate ??
                createTrekViewmodel.endDate ??
                DateTime.now(),
      lastDate: DateTime(2035),
    );

    if (picked != null) {
      if (isStart) {
        createTrekViewmodel.setStartDate(picked);
      } else {
        createTrekViewmodel.setEndDate(picked);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: .center,
        children: [
          Image.asset(
            //place image later through viewmodel
            "",
            height: MediaQuery.of(context).size.height * 0.4,
            width: MediaQuery.of(context).size.width * 0.8,
          ),
          _gap,
          Text(
            //Load the name of the trek spot
            "Placeholder",
            style: TextStyle(fontSize: 22),
          ),
          _gap,
          Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                //Location here
                "Location: Placeholder",
                style: TextStyle(fontSize: 22),
              ),
              _gap,
              Text(
                //Difficulty
                "Difficulty: Placeholder",
                style: TextStyle(fontSize: 22),
              ),
              _gap,
              Text(
                //Altitude here
                "Altittude: Placeholder",
                style: TextStyle(fontSize: 22),
              ),
            ],
          ),
          _gap,
          Text(
            "Select Date",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          Row(
            mainAxisAlignment: .spaceAround,
            children: [
              DateField(
                label: 'From',
                date: createTrekViewmodel.startDate,
                onTap: () => selectDate(isStart: true),
              ),
              DateField(
                label: "To",
                date: createTrekViewmodel.endDate,
                onTap: () => selectDate(isStart: false),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
