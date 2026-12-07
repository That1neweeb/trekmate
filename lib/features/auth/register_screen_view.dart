import 'package:material_ui/material_ui.dart';
import 'package:trekmate/features/auth/register_viewmodel.dart';
import 'package:trekmate/features/auth/signin_screen_view.dart';
import 'package:trekmate/widgets/custom_elevatedbutton_widget.dart';
import 'package:trekmate/widgets/custom_textformfield_widget.dart';

class RegisterScreenView extends StatefulWidget {
  const new({super.key});

  @override
  State<RegisterScreenView> createState() => _RegisterScreenViewState();
}

class _RegisterScreenViewState extends State<RegisterScreenView> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController pwdController = TextEditingController();
  final TextEditingController confirmpwdController = TextEditingController();

  final RegisterViewmodel registerViewmodel = RegisterViewmodel();

  final _gap = SizedBox(
    height: 20,
  );

  final _globalkey = GlobalKey<FormState>();

  // Register function here
  void register() {
    if (!_globalkey.currentState!.validate()) return;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Form(
          key: _globalkey,
          child: Column(
            // crossAxisAlignment: .center,
            children: [
              _gap,
              Image.asset(
                "assests/icons/trekMate_logo.png",
                width: 100,
              ),
              Text("Welcome to TrekMate, \nRegister to get Started"),
              _gap,
              CustomTextformfieldWidget(
                controller: usernameController,
                labelText: "Enter your username",
                errorText: "Username is required",
              ),
              _gap,
              CustomTextformfieldWidget(
                controller: emailController,
                labelText: "Enter your gmail",
                errorText: "",
                validator: (value) {
                  return registerViewmodel.validateGmail(value);
                },
              ),
              _gap,
              CustomTextformfieldWidget(
                controller: pwdController,
                labelText: "Enter a password",
                errorText: "Enter your password",
                isObscure: true,
              ),
              _gap,
              CustomTextformfieldWidget(
                controller: confirmpwdController,
                labelText: "Confirm your password",
                errorText: "",
                isObscure: true,
                validator: (value) {
                  return registerViewmodel.validatePasswords(
                    value,
                    pwdController.text,
                  );
                },
              ),
              _gap,
              CustomElevatedbuttonWidget(
                function: register,
                buttonLabel: "Register",
              ),
              SizedBox(
                height: 5,
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SigninScreenView(),
                    ),
                  );
                },
                style: TextButton.styleFrom(
                  foregroundColor: Color.fromRGBO(108, 134, 159, 100),
                ),
                child: const Text("Already have an account, Sign In"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
