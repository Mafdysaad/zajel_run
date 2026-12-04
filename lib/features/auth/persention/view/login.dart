import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:zajel_run/core/const/colors/colors_app.dart';
import 'package:zajel_run/core/enum/user_role.dart';
import 'package:zajel_run/core/function/validinput.dart';
import 'package:zajel_run/core/router/approutes.dart';
import 'package:zajel_run/core/utils/fontStryle.dart';
import 'package:zajel_run/features/auth/persention/viewmodle/manger/cubit/auth_cubit.dart';
import 'package:zajel_run/features/auth/persention/viewmodle/manger/cubit/auth_state.dart';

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
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is LoginSuccess) {
            var role = UserRole.fromString(state.loginModel.data!.user!.role!);
            switch (role) {
              case UserRole.passenger:
                context.go(Approutes.kPassangerHome);
                break;
              case UserRole.driver:
                context.go(Approutes.kDriverHome);
                break;

              case UserRole.supervisor:
                context.go(Approutes.kSupervisorHome);
                break;
            }
          }

          if (state is AuthFailure) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          final isLoading = state is LoginLoading;
          return Stack(
            children: [
              Background(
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
                        validator: (val) =>
                            Validators.validateEmailOrPhone(val),
                      ),

                      CustomTextField(
                        icon: Icons.lock,
                        title: l10n.password,
                        controller: passwordcontroller,

                        suffixIcon: Icons.visibility_off_outlined,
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
                            context.read<AuthCubit>().login({
                              "login": emailcontroller.text.trim(),
                              "password": passwordcontroller.text,
                              "device_name": "flutter_ios",
                            });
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
              if (isLoading)
                Positioned.fill(
                  child: AbsorbPointer(
                    absorbing: true,
                    child: Container(
                      color: Colors.black.withValues(alpha: 0.35),
                      child: const Center(
                        child: CircularProgressIndicator(
                          color: Color(0xFF246775),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
