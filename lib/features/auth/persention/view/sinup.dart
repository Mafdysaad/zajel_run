import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:zajel_run/core/const/colors/colors_app.dart';
import 'package:zajel_run/core/enum/user_role.dart';
import 'package:zajel_run/core/function/validinput.dart';
import 'package:zajel_run/core/router/approutes.dart';
import 'package:zajel_run/core/utils/fontStryle.dart';
import 'package:zajel_run/features/auth/persention/view/widgets/custom_singup.dart';
import 'package:zajel_run/features/auth/persention/view/widgets/police.dart';
import 'package:zajel_run/features/auth/persention/viewmodle/manger/cubit/auth_cubit.dart';
import 'package:zajel_run/features/auth/persention/viewmodle/manger/cubit/auth_state.dart';
import 'package:zajel_run/l10n/app_localizations.dart';
import 'package:zajel_run/core/widgets/CustomTextField.dart';
import 'package:zajel_run/core/widgets/background.dart';
import 'package:zajel_run/core/widgets/circuleshap.dart';
import 'package:zajel_run/core/widgets/custom_buttom.dart';

class Sinup extends StatefulWidget {
  const Sinup({super.key});

  @override
  State<Sinup> createState() => _SinupState();
}

class _SinupState extends State<Sinup> {
  final fullNameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  bool isPrivacyAccepted = false;
  bool showPrivacyError = false;
  @override
  void dispose() {
    fullNameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: Form(
        key: formKey,
        child: BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is RegisterSuccess) {
              context.push(
                Approutes.kverifyAccount,
                extra: {
                  'email': emailController.text.trim(),
                  'purpose': OtpPurpose.register,
                },
              );
            }

            if (state is AuthFailure) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
          builder: (context, state) {
            final isLoading = state is RegisterLoading;
            return Background(
              height: 1050,
              appbarflex: 1,
              bodyflex: 3,
              appbarchild: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Flexible(
                        child: Circlsahap(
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
                      ),
                    ],
                  ),
                  Spacer(),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      l10n.getStartedToday,
                      textAlign: TextAlign.left,
                      style: Fontstyle.openSansBold38(context),
                    ),
                  ),
                ],
              ),
              bodychild: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2,
                children: [
                  SizedBox(height: 15),
                  CustomTextField(
                    icon: Icons.person_sharp,
                    title: l10n.fullName,
                    keyboardtype: TextInputType.text,
                    controller: fullNameController,
                    validator: (val) =>
                        Validators.validInput(val!, 30, 5, 'username'),
                  ),

                  CustomTextField(
                    icon: Icons.phone_android,
                    title: l10n.phonenumber,
                    keyboardtype: TextInputType.phone,
                    controller: phoneController,
                    validator: (vail) =>
                        Validators.validInput(vail!, 11, 5, 'phone'),
                  ),

                  CustomTextField(
                    icon: Icons.mail_outline,
                    title: l10n.emailAddress,
                    keyboardtype: TextInputType.emailAddress,
                    controller: emailController,
                    validator: (val) {
                      return Validators.validInput(val!, 30, 5, 'email');
                    },
                  ),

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
                  SizedBox(height: 10),
                  CustomAgreementCheckbox(
                    onChanged: (value) {
                      setState(() {
                        isPrivacyAccepted = value ?? false;

                        if (isPrivacyAccepted) {
                          showPrivacyError = false;
                        }
                      });
                    },
                    value: isPrivacyAccepted,
                    onPrivacyTap: () {},
                    onAgreementTap: () {},
                    showError: showPrivacyError,
                  ),
                  SizedBox(height: 30),
                  CustomButtom(
                    backgroundColor: Color(ColorsApp.appBarColor),
                    width: double.infinity,
                    textColor: Colors.white,
                    title: l10n.createAccount,
                    loading: isLoading,
                    onpressed: isLoading
                        ? () {}
                        : () {
                            if (!isPrivacyAccepted) {
                              setState(() {
                                showPrivacyError = true;
                              });
                              return;
                            }

                            if (!formKey.currentState!.validate()) {
                              return;
                            }

                            setState(() {
                              showPrivacyError = false;
                            });

                            context.read<AuthCubit>().register({
                              "name": fullNameController.text.trim(),
                              "phone": phoneController.text.trim(),
                              "email": emailController.text.trim(),
                              "password": passwordController.text,
                              "password_confirmation":
                                  confirmPasswordController.text,
                              "lang": "en",
                              "device_name": "flutter_android",
                            });
                          },
                  ),
                  Cusomsingup(
                    textone: l10n.alreadyHaveAnAccount,
                    textwo: l10n.login,
                    onTap: () {
                      context.push(Approutes.kLogin);
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
