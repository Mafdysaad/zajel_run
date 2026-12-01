import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:zajel_run/core/const/colors/colors_app.dart';
import 'package:zajel_run/core/function/validinput.dart';
import 'package:zajel_run/core/utils/approutes.dart';
import 'package:zajel_run/core/utils/fontStryle.dart';

import 'package:zajel_run/l10n/app_localizations.dart';
import 'package:zajel_run/features/auth/persention/view/widgets/custom_option.dart';
import 'package:zajel_run/features/auth/persention/view/widgets/custom_or.dart';
import 'package:zajel_run/features/auth/persention/view/widgets/custom_remmimber.dart';
import 'package:zajel_run/features/auth/persention/view/widgets/custom_singup.dart';

import 'package:zajel_run/core/widgets/CustomTextField.dart';
import 'package:zajel_run/core/widgets/background.dart';
import 'package:zajel_run/core/widgets/custom_buttom.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final formKey = GlobalKey<FormState>();
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();

  @override
  void dispose() {
    emailcontroller.dispose();
    passwordcontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: Background(
        height: 940,
        appbarflex: 1,
        bodyflex: 3,
        appbarchild: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              l10n.welcomeBack,
              textAlign: TextAlign.left,
              style: Fontstyle.openSansBold38(context),
            ),
          ],
        ),
        bodychild: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 15),
              CustomTextField(
                icon: Icons.mail_outline,
                controller: emailcontroller,
                title: l10n.emailAddress,
                keyboardtype: TextInputType.emailAddress,
                validator: (val) => Validators.validInput(val!, 30, 5, 'email'),
              ),

              CustomTextField(
                icon: Icons.lock,
                title: l10n.password,
                controller: passwordcontroller,
                keyboardtype: TextInputType.visiblePassword,
                validator: (val) =>
                    Validators.validInput(val!, 14, 8, 'loginPassword'),
              ),
              SizedBox(height: 10),
              CustomRememberMe(
                rememberMe: true,
                onRememberChanged: (v) {},
                onForgotPasswordTap: () {
                  context.push(Approutes.kForgetpassword);
                },
              ),
              SizedBox(height: 30),
              CustomButtom(
                backgroundColor: Color(ColorsApp.appBarColor),
                width: double.infinity,
                textColor: Colors.white,
                title: l10n.login,
                onpressed: () {
                  if (formKey.currentState!.validate()) {
                    context.push(Approutes.kHomeRoute);
                  }
                },
              ),
              CustomOR(),
              SizedBox(height: 20),
              Customoption(),
              SizedBox(height: 30),
              Cusomsingup(
                textone: l10n.dontHaveAnAccount,
                textwo: l10n.createAccount,
                onTap: () {
                  context.push(Approutes.kSinup);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
