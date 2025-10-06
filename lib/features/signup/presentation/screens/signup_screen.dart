import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/helper/spacing.dart';
import '../../../../core/widgets/app_elevated_button.dart';
import '../../../login/presentation/widgets/auth_header.dart';
import '../widgets/signup_form.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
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
              const AuthHeader(title: 'Sign Up'),
              const Spacer(),
              SignupForm(),
              const Spacer(),
            ],
          ),
        ),
      ),
      bottomSheet: AppElevatedButton(buttonText: 'Sign Up', onPressed: () {}),
    );
  }
}
