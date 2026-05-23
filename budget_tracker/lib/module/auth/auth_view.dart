import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_assets.dart';
import '../../widget/custom_text_field.dart';
import '../../widget/custom_button.dart';
import 'auth_controller.dart';

class AuthView extends GetView<AuthController> {
  const AuthView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.primaryGradient,
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // App Icon
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(
                      AppAssets.currencyIcon,
                      size: 40,
                      color: AppColors.whiteTextColor,
                    ),
                  ),
                  const SizedBox(height: 32),
                  
                  // Welcome Text
                  const Text(
                    'Welcome to BudgetWise',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.whiteTextColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Sign in to continue',
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.whiteTextColor,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 48),
                  
                  // Login Form Card
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppColors.whiteTextColor,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Form(
                      key: controller.formKey,
                      child: Column(
                        children: [
                          // Email Field
                          CustomTextField(
                            label: 'Email',
                            hint: 'Enter your email',
                            controller: controller.emailController,
                            keyboardType: TextInputType.emailAddress,
                            validator: controller.validateEmail,
                            prefixIcon: const Icon(
                              AppAssets.emailIcon,
                              color: AppColors.hintTextColor,
                            ),
                          ),
                          const SizedBox(height: 20),
                          
                          // Password Field
                          Obx(
                            () => CustomTextField(
                              label: 'Password',
                              hint: 'Enter your password',
                              controller: controller.passwordController,
                              obscureText: !controller.isPasswordVisible.value,
                              validator: controller.validatePassword,
                              prefixIcon: const Icon(
                                AppAssets.passwordIcon,
                                color: AppColors.hintTextColor,
                              ),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  controller.isPasswordVisible.value
                                      ? AppAssets.visibilityOffIcon
                                      : AppAssets.visibilityIcon,
                                  color: AppColors.hintTextColor,
                                ),
                                onPressed: controller.togglePasswordVisibility,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          
                          // Forgot Password
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: controller.goToForgotPassword,
                              child: const Text(
                                'Forgot Password?',
                                style: TextStyle(
                                  color: AppColors.activeTabColor,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),
                          
                          // Login Button
                          Obx(
                            () => GradientButton(
                              text: 'Login',
                              onPressed: controller.isLoading.value
                                  ? null
                                  : controller.login,
                              isLoading: controller.isLoading.value,
                              height: 56,
                            ),
                          ),
                          const SizedBox(height: 24),
                          
                          // Divider
                          Row(
                            children: [
                              Expanded(
                                child: Container(
                                  height: 1,
                                  color: AppColors.borderColor,
                                ),
                              ),
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 16),
                                child: Text(
                                  'OR',
                                  style: TextStyle(
                                    color: AppColors.secondaryTextColor,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Container(
                                  height: 1,
                                  color: AppColors.borderColor,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),
                          
                          // Google Sign In Button
                          Obx(
                            () => CustomButton(
                              text: 'Continue with Google',
                              onPressed: controller.isLoading.value
                                  ? null
                                  : controller.signInWithGoogle,
                              isLoading: controller.isLoading.value,
                              isOutlined: true,
                              backgroundColor: AppColors.cardBackgroundColor,
                              textColor: AppColors.primaryTextColor,
                              height: 56,
                              icon: const Icon(
                                AppAssets.googleIcon,
                                color: AppColors.primaryTextColor,
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),
                          
                          // Sign Up Link
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                "Don't have an account? ",
                                style: TextStyle(
                                  color: AppColors.secondaryTextColor,
                                ),
                              ),
                              TextButton(
                                onPressed: controller.goToSignUp,
                                child: const Text(
                                  'Sign Up',
                                  style: TextStyle(
                                    color: AppColors.activeTabColor,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
