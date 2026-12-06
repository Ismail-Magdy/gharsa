import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/app_fonts.dart";
import "package:gharsa/core/theming/font_weight_helper.dart";
import "package:gharsa/core/widgets/custom_button.dart";
import "package:gharsa/core/widgets/custom_text_field.dart";
import "package:gharsa/features/login/domain/entities/login_params.dart";
import "package:gharsa/features/login/presentation/cubit/login_cubit.dart";
import "package:gharsa/features/login/presentation/cubit/login_state.dart";

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _rememberMe = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() != true) return;

    FocusScope.of(context).unfocus();
    context.read<LoginCubit>().login(
      LoginParams(
        email: _emailController.text.trim(),
        password: _passwordController.text,
        rememberMe: _rememberMe,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          CustomTextFormField(
            controller: _emailController,
            hintText: "البريد الإلكتروني",
            fieldType: .email,
          ),
          verticalSpace(14),
          CustomTextFormField(
            controller: _passwordController,
            hintText: "كلمة المرور",
            fieldType: .password,
          ),
          verticalSpace(12),
          Row(
            mainAxisAlignment: .spaceBetween,
            textDirection: .rtl,
            children: [
              Row(
                mainAxisSize: .min,
                textDirection: .rtl,
                children: [
                  SizedBox(
                    width: 24.w,
                    height: 24.h,
                    child: Checkbox(
                      value: _rememberMe,
                      activeColor: AppColors.primaryColor,
                      checkColor: AppColors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: .circular(5.r),
                      ),
                      side: BorderSide(
                        color: AppColors.primaryColor.withValues(alpha: 0.6),
                        width: 1.4,
                      ),
                      onChanged: (value) {
                        setState(() {
                          _rememberMe = value ?? false;
                        });
                      },
                    ),
                  ),
                  horizontalSpace(6),
                  GestureDetector(
                    onTap: () {
                      setState(() => _rememberMe = !_rememberMe);
                    },
                    child: Text(
                      "تذكرني",
                      style: TextStyle(
                        fontFamily: AppFonts.cairo,
                        fontSize: 14.sp,
                        fontWeight: FontWeightHelper.medium,
                        color: AppColors.darkGrey,
                      ),
                    ),
                  ),
                ],
              ),
              TextButton(
                // TODO: Implement Forgot Password Navigation
                onPressed: () {},
                style: TextButton.styleFrom(
                  padding: .zero,
                  minimumSize: .zero,
                  tapTargetSize: .shrinkWrap,
                ),
                child: Text(
                  "نسيت كلمة المرور؟",
                  style: TextStyle(
                    fontFamily: AppFonts.cairo,
                    fontSize: 14.sp,
                    fontWeight: FontWeightHelper.medium,
                    color: AppColors.linkBlue,
                  ),
                ),
              ),
            ],
          ),
          verticalSpace(24),
          BlocBuilder<LoginCubit, LoginState>(
            builder: (context, state) {
              return CustomButton(
                text: "تسجيل الدخول",
                isLoading: state is LoginLoading,
                onPressed: _submit,
                height: 48.h,
                borderRadius: 12.r,
              );
            },
          ),
        ],
      ),
    );
  }
}
