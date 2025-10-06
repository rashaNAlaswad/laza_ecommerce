import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/helper/spacing.dart';
import '../../../../core/widgets/app_elevated_button.dart';
import '../../../login/presentation/widgets/auth_header.dart';
import '../../../login/presentation/widgets/login_form.dart';
import '../../../login/presentation/widgets/terms_and_conditions.dart';
import '../widgets/forgot_password_link.dart';
import '../widgets/remember_me_toggle.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              verticalSpace(40),
              const AuthHeader(
                title: 'Welcome',
                subtitle: 'Please enter your data to continue',
              ),
              const Spacer(),
              LoginForm(),
              verticalSpace(30),
              Align(
                alignment: Alignment.centerRight,
                child: ForgotPasswordLink(),
              ),
              verticalSpace(30),
              RememberMeToggle(),
              const Spacer(),
              const TermsAndConditions(),
              const Spacer(),
            ],
          ),
        ),
      ),
      bottomSheet: AppElevatedButton(buttonText: 'Login', onPressed: () {}),
    );
  }
}
