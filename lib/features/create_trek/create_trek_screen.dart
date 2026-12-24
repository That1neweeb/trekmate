import 'package:material_ui/material_ui.dart';
import 'package:trekmate/features/create_trek/create_trek_viewmodel.dart';
import 'package:trekmate/models/trek.dart';
import 'package:trekmate/widgets/custom_elevatedbutton_widget.dart';
import 'package:trekmate/widgets/datepicker_widget.dart';

class CreateTrekScreen extends StatefulWidget {
  const CreateTrekScreen({
    super.key,
    required this.trekDetails,
  });

  final Trek trekDetails;

  @override
  State<CreateTrekScreen> createState() => _CreateTrekScreenState();
}

class _CreateTrekScreenState extends State<CreateTrekScreen> {
  final _gap = SizedBox(height: 4);
  final _largeGap = SizedBox(
    height: 16,
  );
  final CreateTrekViewmodel createTrekViewmodel = CreateTrekViewmodel();

  // Date picker handling
  Future<void> selectDate({required bool isStart}) async {
    final picked = await showDatePicker(
      context: context,
      firstDate: isStart
          ? DateTime.now()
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

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(25.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _gap,
              Image.asset(
                //place image later through viewmodel
                widget.trekDetails.imageUrl,
                height: MediaQuery.of(context).size.height * 0.25,
                width: MediaQuery.of(context).size.width * 0.8,
                fit: BoxFit.fill,
              ),
              _gap,
              Text(
                //Load the name of the trek spot
                widget.trekDetails.name,
                style: TextStyle(fontSize: 22),
              ),
              _largeGap,
              Container(
                height: 125,
                width: MediaQuery.of(context).size.width * 0.8,
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      //Location here
                      "Location: ${widget.trekDetails.location}",
                      style: TextStyle(fontSize: 20),
                    ),
                    _gap,
                    Text(
                      //Difficulty
                      "Difficulty: ${widget.trekDetails.diff.name}",
                      style: TextStyle(fontSize: 20),
                    ),
                    _gap,
                    Text(
                      //Altitude here
                      "Altittude: ${widget.trekDetails.altitude}",
                      style: TextStyle(fontSize: 20),
                    ),
                  ],
                ),
              ),
              _gap,
              Text(
                "Select Date",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              _largeGap,
              Row(
                mainAxisAlignment: .spaceAround,
                children: [
                  Expanded(
                    child: DateField(
                      label: 'From',
                      date: createTrekViewmodel.startDate,
                      onTap: () => selectDate(isStart: true),
                    ),
                  ),
                  Expanded(
                    child: DateField(
                      label: "To",
                      date: createTrekViewmodel.endDate,
                      onTap: () => selectDate(isStart: false),
                    ),
                  ),
                ],
              ),
              _largeGap,
              _largeGap,
              CustomElevatedbuttonWidget(
                function: () {},
                buttonLabel: "Invite Friends",
                buttonHeight: 40,
                buttonWidth: 175,
              ),
              _largeGap,
              CustomElevatedbuttonWidget(
                function: () {},
                buttonLabel: "Create trekking event",
                buttonHeight: 40,
                buttonWidth: 250,
                color: Color.fromRGBO(15, 118, 110, 100),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
