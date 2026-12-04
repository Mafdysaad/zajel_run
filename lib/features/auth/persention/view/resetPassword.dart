import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:zajel_run/core/const/colors/colors_app.dart';
import 'package:zajel_run/core/function/validinput.dart';
import 'package:zajel_run/core/utils/fontStryle.dart';
import 'package:zajel_run/core/widgets/CustomTextField.dart';
import 'package:zajel_run/core/widgets/background.dart';
import 'package:zajel_run/core/widgets/circuleshap.dart';
import 'package:zajel_run/core/widgets/custom_buttom.dart';

class Resetpassword extends StatefulWidget {
  const new({super.key});

  @override
  State<Resetpassword> createState() => _ResetpasswordState();
}

class _ResetpasswordState extends State<Resetpassword> {
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  @override
  void dispose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Background(
            height: 900,
            appbarflex: 1,
            bodyflex: 3,
            appbarchild: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Circlsahap(
                      child: IconButton(
                        onPressed: () {
                          context.pop();
                        },
                        icon: const Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                    ),
                  ],
                ),
                Spacer(),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    'Reset Your password',
                    textAlign: TextAlign.left,
                    style: Fontstyle.openSansBold38(context),
                  ),
                ),
              ],
            ),
            bodychild: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 40),
                CustomTextField(
                  icon: Icons.lock,
                  title: l10n.password,
                  suffixIcon: Icons.visibility_off,
                  keyboardtype: TextInputType.emailAddress,
                  controller: passwordController,
                  validator: (val) {
                    return Validators.validInput(val!, 14, 8, 'password');
                  },
                ),

                CustomTextField(
                  icon: Icons.lock,
                  title: l10n.confirmpassword,
                  suffixIcon: Icons.visibility_off,
                  keyboardtype: TextInputType.emailAddress,
                  controller: confirmPasswordController,
                  validator: (val) {
                    return Validators.validInput(
                      val!,
                      14,
                      8,
                      'confirmpassword_singup',
                      comparing: passwordController.text,
                    );
                  },
                ),

                CustomButtom(
                  backgroundColor: Color(ColorsApp.appBarColor),
                  width: double.infinity,
                  textColor: Colors.white,
                  title: "Reset",
                  onpressed: () {},
                ),
              ],
            ),
          ),
          if (state is ForgotPasswordLoading)
            Positioned.fill(
              child: AbsorbPointer(
                absorbing: true,
                child: Container(
                  color: Colors.black.withValues(alpha: 0.35),
                  child: const Center(
                    child: CircularProgressIndicator(color: Color(0xFF246775)),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
