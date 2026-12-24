import 'package:material_ui/material_ui.dart';

class DateField extends StatelessWidget {
  final String label;
  final DateTime? date;
  final VoidCallback onTap;

  const DateField({
    super.key,
    required this.label,
    required this.date,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final formattedDate = date == null
        ? 'yyyy/mm/dd'
        : '${date!.year}/'
              '${date!.month.toString().padLeft(2, '0')}/'
              '${date!.day.toString().padLeft(2, '0')}/';

    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 16),
        ),
        SizedBox(
          height: 4,
        ),

        SizedBox(
          height: 35,
          width: 150,
          child: ElevatedButton(
            onPressed: onTap,
            style: ElevatedButton.styleFrom(
              backgroundColor: Color.fromRGBO(168, 182, 213, 100),
            ),
            child: Text(
              formattedDate,
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}
