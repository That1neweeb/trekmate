import 'package:material_ui/material_ui.dart';

class H1Text extends StatelessWidget {
  const new({
    super.key,
    required this.text,
  });

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(fontSize: 16, fontWeight: .bold),
    );
  }
}
