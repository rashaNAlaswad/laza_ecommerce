import 'package:flutter/material.dart';
import '../../../../core/helper/app_regex.dart';
import '../../../../core/helper/spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_text_form_field.dart';
import 'password_field.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key, this.onForgotPasswordPressed});

  final VoidCallback? onForgotPasswordPressed;

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isEmailValid = false;
  bool _hasEmailText = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    return AppRegex.isEmailValid(value)
        ? null
        : 'Please enter a valid email address';
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    return AppRegex.isPasswordValid(value)
        ? null
        : 'Password must contain at least 8 characters with uppercase, lowercase, number and special character';
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Email', style: AppTextStyles.font15grayRegular),
          verticalSpace(8),
          Stack(
            children: [
              AppTextFormField(
                controller: _emailController,
                validator: (value) => _validateEmail(value),
                keyboardType: TextInputType.emailAddress,
                onChanged: (value) {
                  setState(() {
                    _hasEmailText = value.isNotEmpty;
                    _isEmailValid = AppRegex.isEmailValid(value);
                  });
                },
              ),
              if (_hasEmailText)
                Positioned(
                  top: 8,
                  right: 8,
                  child: _isEmailValid
                      ? Icon(Icons.check, color: AppColors.green, size: 20)
                      : Icon(Icons.close, color: AppColors.red, size: 20),
                ),
            ],
          ),
          verticalSpace(20),
          PasswordField(
            controller: _passwordController,
            validator: (value) => _validatePassword(value),
          ),
        ],
      ),
    );
  }
}
