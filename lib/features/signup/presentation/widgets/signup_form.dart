import 'package:flutter/material.dart';
import '../../../../core/helper/app_regex.dart';
import '../../../../core/helper/spacing.dart';
import '../../../../core/helper/validators.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_text_form_field.dart';
import '../../../login/presentation/widgets/password_field.dart';

class SignupForm extends StatefulWidget {
  const SignupForm({super.key, this.onForgotPasswordPressed});

  final VoidCallback? onForgotPasswordPressed;

  @override
  State<SignupForm> createState() => _SignupFormState();
}

class _SignupFormState extends State<SignupForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  bool _isEmailValid = false;
  bool _hasEmailText = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('First Name', style: AppTextStyles.font15grayRegular),
          verticalSpace(8),
          AppTextFormField(
            controller: _firstNameController,
            validator: Validators.validateName,
          ),
          verticalSpace(20),
          Text('Last Name', style: AppTextStyles.font15grayRegular),
          verticalSpace(8),
          AppTextFormField(
            controller: _lastNameController,
            validator: Validators.validateName,
          ),
          verticalSpace(20),
          Text('Email', style: AppTextStyles.font15grayRegular),
          verticalSpace(8),
          Stack(
            children: [
              AppTextFormField(
                controller: _emailController,
                validator: Validators.validateEmail,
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
            validator: Validators.validatePassword,
          ),
        ],
      ),
    );
  }
}
