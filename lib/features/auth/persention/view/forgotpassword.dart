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
import 'package:zajel_run/features/auth/persention/view/widgets/custom_singup.dart';
import 'package:zajel_run/core/widgets/CustomTextField.dart';
import 'package:zajel_run/core/widgets/background.dart';
import 'package:zajel_run/core/widgets/circuleshap.dart';
import 'package:zajel_run/core/widgets/custom_buttom.dart';

class Forgotpassword extends StatefulWidget {
  const Forgotpassword({super.key});

  @override
  State<Forgotpassword> createState() => _VerifyAccountState();
}

class _VerifyAccountState extends State<Forgotpassword> {
  TextEditingController emailcontroller = TextEditingController();
  @override
  void dispose() {
    emailcontroller.dispose();
    super.dispose();
  }

  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is ForgotPasswordSuccess) {
            context.go(
              Approutes.kverifyAccount,
              extra: {
                'email': emailcontroller.text.trim(),
                'purpose': OtpPurpose.resetPassword,
              },
            );
          }
          if (state is AuthFailure) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          return Stack(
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
                        l10n.forgotPassword,
                        textAlign: TextAlign.left,
                        style: Fontstyle.openSansBold38(context),
                      ),
                    ),
                  ],
                ),
                bodychild: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 40),
                      CustomTextField(
                        title: l10n.emailAddress,
                        controller: emailcontroller,
                        icon: Icons.email_outlined,
                        keyboardtype: TextInputType.emailAddress,
                        validator: (val) =>
                            Validators.validateEmailOrPhone(val),
                      ),
                      SizedBox(height: 30),
                      CustomButtom(
                        backgroundColor: Color(ColorsApp.appBarColor),
                        width: double.infinity,
                        textColor: Colors.white,
                        title: l10n.sendCode,
                        onpressed: () {
                          if (formKey.currentState!.validate()) {
                            context.read<AuthCubit>().forgotPassword({
                              "email": emailcontroller.text.trim(),
                            });
                          }
                        },
                      ),
                      SizedBox(height: 40),
                      Cusomsingup(
                        textone: l10n.goBackTo,
                        textwo: l10n.login,
                        onTap: () {
                          context.push(Approutes.kLogin);
                        },
                      ),
                    ],
                  ),
                ),
              ),
              if (state is ForgotPasswordLoading)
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
