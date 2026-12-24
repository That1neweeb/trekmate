import 'package:material_ui/material_ui.dart';
import 'package:trekmate/widgets/h1_text.dart';

class CustomElevatedbuttonWidget extends StatelessWidget {
  final VoidCallback? function;
  final String buttonLabel;

  final double? buttonHeight;
  final double? buttonWidth;

  final Color? color;

  const CustomElevatedbuttonWidget({
    super.key,
    required this.function,
    required this.buttonLabel,
    this.buttonHeight,
    this.buttonWidth,
    this.color,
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
          backgroundColor: color ?? Color.fromRGBO(22, 163, 74, 100),
          foregroundColor: Color.fromRGBO(248, 250, 252, 100),
        ),
        child: H1Text(
          text: buttonLabel,
        ),
      ),
    );
  }
}
