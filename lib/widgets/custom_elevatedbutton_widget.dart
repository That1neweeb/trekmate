import 'package:material_ui/material_ui.dart';

class CustomElevatedbuttonWidget extends StatelessWidget {
  final VoidCallback? function;
  final String buttonLabel;

  final double? buttonHeight;
  final double? buttonWidth;

  const CustomElevatedbuttonWidget({
    super.key,
    required this.function,
    required this.buttonLabel,
    this.buttonHeight,
    this.buttonWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: buttonWidth ?? double.infinity,
      height: buttonHeight ?? 50,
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
