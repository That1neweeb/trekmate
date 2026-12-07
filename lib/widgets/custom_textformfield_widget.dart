import 'package:material_ui/material_ui.dart';

class CustomTextformfieldWidget extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final String errorText;
  final bool isObscure;
  // a seperator validator for sepecific conditions
  final String? Function(String?)? validator;

  final ValueChanged<String>? onChanged;

  const new({
    super.key,
    required this.controller,
    required this.labelText,
    required this.errorText,
    this.isObscure = false,
    this.onChanged,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: isObscure,
      onChanged: onChanged,

      decoration: InputDecoration(
        filled: true,
        fillColor: Color.fromRGBO(168, 182, 213, 100),
        labelText: labelText,
        border: OutlineInputBorder(),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color.fromRGBO(105, 129, 181, 100)),
          borderRadius: BorderRadius.circular(15),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.red),
        ),
      ),
      validator:
          validator ??
          (value) {
            if (value == null || value.isEmpty) {
              return errorText;
            }
            return null;
          },
    );
  }
}
