import 'package:material_ui/material_ui.dart';

class CustomElevatedbuttonWidget extends StatelessWidget {
  final VoidCallback? function;
  final String buttonLabel;
  const new({
    super.key,
    required this.function,
    required this.buttonLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: function,
        style: ElevatedButton.styleFrom(
          alignment: Alignment.center,
          backgroundColor: Color.fromRGBO(22, 163, 74, 100),
          foregroundColor: Color.fromRGBO(248, 250, 252, 100),
        ),
        child: Text(buttonLabel),
      ),
    );
  }
}
