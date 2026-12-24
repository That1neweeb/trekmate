import 'package:flutter/widgets.dart';

class H2Text extends StatelessWidget {
  const new({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 14,
      ),
    );
  }
}
