import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart';

import 'package:zajel_run/core/const/colors/colors_app.dart';
import 'package:zajel_run/core/enum/user_role.dart';
import 'package:zajel_run/core/router/approutes.dart';
import 'package:zajel_run/core/utils/fontStryle.dart';
import 'package:zajel_run/features/auth/persention/viewmodle/manger/cubit/auth_cubit.dart';
import 'package:zajel_run/features/auth/persention/viewmodle/manger/cubit/auth_state.dart';
import 'package:zajel_run/l10n/app_localizations.dart';
import 'package:zajel_run/features/auth/persention/view/widgets/resendcodeTimer.dart';
import 'package:zajel_run/core/widgets/background.dart';
import 'package:zajel_run/core/widgets/circuleshap.dart';

class VerifyAccount extends StatefulWidget {
  final String email;
  final OtpPurpose purpose;
  const VerifyAccount({super.key, required this.email, required this.purpose});

  @override
  State<VerifyAccount> createState() => _VerifyAccountState();
}

class _VerifyAccountState extends State<VerifyAccount> {
  late TextEditingController otpController;

  late FocusNode otpFocusNode;
  @override
  void initState() {
    otpController = TextEditingController();
    otpFocusNode = FocusNode();
    super.initState();
  }

  @override
  void dispose() {
    otpController.dispose();
    otpFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isResetPassword = widget.purpose == OtpPurpose.resetPassword;
    final l10n = AppLocalizations.of(context)!;
    final defaultPinTheme = PinTheme(
      width: 60,
      height: 62,
      margin: EdgeInsets.all(8),
      textStyle: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Colors.black,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Color(ColorsApp.grayColor)),
      ),
    );

    return Scaffold(
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is VerifyOtpSuccess) {
            isResetPassword
                ? context.go(Approutes.kResetPassword)
                : context.go(Approutes.kPassangerHome);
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
                      isResetPassword? "Reset Password Verification" :l10n.verifyYourAccount,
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
                    Pinput(
                      length: 4,
                      controller: otpController,
                      onCompleted: (value) =>
                          context.read<AuthCubit>().verifyResetOtp({
                            "email": widget.email,
                            "otp": otpController.value,
                          }),
                      focusNode: otpFocusNode,
                      defaultPinTheme: defaultPinTheme,
                      focusedPinTheme: defaultPinTheme.copyWith(
                        decoration: defaultPinTheme.decoration!.copyWith(
                          border: Border.all(
                            color: const Color(0xFF246775),
                            width: 2,
                          ),
                        ),
                      ),
                      submittedPinTheme: defaultPinTheme.copyWith(
                        decoration: defaultPinTheme.decoration!.copyWith(
                          border: Border.all(
                            color: const Color(0xFF246775),
                            width: 2,
                          ),
                        ),
                      ),
                      keyboardType: TextInputType.number,
                      showCursor: true,
                      autofocus: true,
                    ),
                    SizedBox(height: 30),
                    ResendCodeTimer(onResend: () {}),
                  ],
                ),
              ),
              if (state is VerifyOtpLoading)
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
