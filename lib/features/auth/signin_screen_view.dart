import 'package:material_ui/material_ui.dart';
import 'package:trekmate/widgets/custom_elevatedbutton_widget.dart';
import 'package:trekmate/widgets/custom_textformfield_widget.dart';

class SigninScreenView extends StatefulWidget {
  const new({super.key});

  @override
  State<SigninScreenView> createState() => _SigninScreenViewState();
}

class _SigninScreenViewState extends State<SigninScreenView> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final _globalkey = GlobalKey<FormState>();

  final _gap = SizedBox(height: 20);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _globalkey,
        child: Column(
          children: [
            _gap,
            Image.asset(
              "assests/icons/trekMate_logo.png",
              width: 100,
            ),
            Text("Welcome to TrekMate"),
            CustomTextformfieldWidget(
              controller: usernameController,
              labelText: "Enter your username",
              errorText: "Username field is empty",
            ),
            _gap,
            CustomTextformfieldWidget(
              controller: passwordController,
              labelText: "Enter password",
              errorText: "Password is empty",
            ),
            _gap,
            CustomElevatedbuttonWidget(function: () {}, buttonLabel: "Sign in"),
            TextButton(
              onPressed: () {},
              child: const Text("Don't have an account, Register"),
            ),
          ],
        ),
      ),
    );
  }
}
