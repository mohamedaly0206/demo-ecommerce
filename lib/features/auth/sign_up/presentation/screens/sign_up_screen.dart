import 'package:demo_ecommerce/core/utils/app_validation.dart';
import 'package:demo_ecommerce/core/values/app_strings.dart';
import 'package:demo_ecommerce/features/auth/sign_up/domain/entities/request/sign_up_data_request_entity.dart';
import 'package:demo_ecommerce/features/auth/sign_up/presentation/cubit/sign_up_cubit.dart';
import 'package:demo_ecommerce/features/auth/sign_up/presentation/cubit/sign_up_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/widgets/custom_text_field.dart';
import '../../../../../core/widgets/primary_button.dart';
import '../../../../../core/theme/theme.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 40),
                Icon(Icons.person_add, size: 80, color: AppTheme.primary),
                const SizedBox(height: 32),
                Text(
                  AppStrings.createAccount,
                  style: Theme.of(
                    context,
                  ).textTheme.displayLarge?.copyWith(fontSize: 32),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  AppStrings.signUpSubtitle,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(fontSize: 16),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 48),
                CustomTextField(
                  controller: nameController,
                  hintText: AppStrings.fullName,
                  prefixIcon: Icons.person_outline,
                  validator: (value) {
                    return AppValidators.validateName(
                      value,
                      fieldName: AppStrings.name,
                    );
                  },
                ),
                const SizedBox(height: 20),
                CustomTextField(
                  controller: emailController,
                  hintText: AppStrings.emailAddress,
                  prefixIcon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    return AppValidators.validateEmail(value);
                  },
                ),
                const SizedBox(height: 20),
                CustomTextField(
                  controller: passwordController,
                  hintText: AppStrings.password,
                  prefixIcon: Icons.lock_outline,
                  isPassword: true,
                  validator: (value) {
                    return AppValidators.validatePassword(value);
                  },
                ),

                const SizedBox(height: 40),
                BlocConsumer<SignUpCubit, SignUpState>(
                  listener: (context, state) {
                    if (state.signUpState.data != null) {
                      context.pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(AppStrings.signUpSuccess),
                        ),
                      );
                    } else if (state.signUpState.errorMessage != null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(state.signUpState.errorMessage!,
                       ), backgroundColor: Colors.red,),
                      );
                    }
                  },
                  builder: (context, state) {
                    return PrimaryButton(
                      text: AppStrings.signUp,
                      isLoading: state.signUpState.isLoading,
                      onPressed: () async {
                        if (_formKey.currentState?.validate() ?? false) {
                          final fullName = nameController.text.trim();
                          final nameParts = fullName.split(RegExp(r'\s+'));
                          final firstName = nameParts.first;
                          final lastName = nameParts.length > 1
                              ? nameParts.sublist(1).join(' ')
                              : '';
                          final email = emailController.text.trim();
                          final username = email.split('@').first;
                          final signUpDataRequest = SignUpDataRequestEntity(
                            firstName: firstName,
                            lastName: lastName,
                            username: username,
                            email: email,
                            password: passwordController.text.trim(),
                          );
                          await context.read<SignUpCubit>().signUp(
                                signUpDataRequest: signUpDataRequest,
                              );
                        }
                      },
                    );
                  },
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(AppStrings.alreadyHaveAccount),
                    GestureDetector(
                      onTap: () {
                        context.pop();
                      },
                      child: Text(
                        AppStrings.login,
                        style: TextStyle(
                          color: AppTheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
