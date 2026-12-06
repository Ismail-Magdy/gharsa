import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/widgets/custom_button.dart";
import "package:gharsa/core/widgets/custom_text_field.dart";
import "package:gharsa/features/signup/domain/entities/sign_up_params.dart";
import "package:gharsa/features/signup/presentation/cubit/sign_up_cubit.dart";
import "package:gharsa/features/signup/presentation/cubit/sign_up_state.dart";

class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _cityController = TextEditingController();
  final _governorateController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _cityController.dispose();
    _governorateController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() != true) return;

    FocusScope.of(context).unfocus();
    context.read<SignUpCubit>().signUp(
          SignUpParams(
            firstName: _firstNameController.text.trim(),
            lastName: _lastNameController.text.trim(),
            email: _emailController.text.trim(),
            mobile: _phoneController.text.trim(),
            city: _cityController.text.trim(),
            governorate: _governorateController.text.trim(),
            password: _passwordController.text,
            confirmPassword: _confirmPasswordController.text,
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
            controller: _firstNameController,
            hintText: "الإسم الأول",
            fieldType: .firstName,
          ),
          verticalSpace(14),
          CustomTextFormField(
            controller: _lastNameController,
            hintText: "الإسم الأخير",
            fieldType: .lastName,
          ),
          verticalSpace(14),
          CustomTextFormField(
            controller: _phoneController,
            hintText: "رقم التليفون",
            fieldType: .phoneNumber,
          ),
          verticalSpace(14),
          CustomTextFormField(
            controller: _cityController,
            hintText: "المدينة",
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return "برجاء إدخال المدينة";
              }
              return null;
            },
          ),
          verticalSpace(14),
          CustomTextFormField(
            controller: _governorateController,
            hintText: "المحافظة",
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return "برجاء إدخال المحافظة";
              }
              return null;
            },
          ),
          verticalSpace(14),
          CustomTextFormField(
            controller: _emailController,
            hintText: "البريد الالكتروني",
            fieldType: .email,
          ),
          verticalSpace(14),
          CustomTextFormField(
            controller: _passwordController,
            hintText: "كلمة المرور",
            fieldType: .password,
          ),
          verticalSpace(14),
          CustomTextFormField(
            controller: _confirmPasswordController,
            hintText: "تأكيد كلمة المرور",
            fieldType: .password,
            validator: (value) {
              final trimmed = value?.trim() ?? "";
              if (trimmed.isEmpty) {
                return "برجاء تأكيد كلمة المرور";
              }
              if (trimmed != _passwordController.text.trim()) {
                return "كلمة المرور غير متطابقة";
              }
              return null;
            },
          ),
          verticalSpace(24),
          BlocBuilder<SignUpCubit, SignUpState>(
            builder: (context, state) {
              return CustomButton(
                text: "اشتراك",
                isLoading: state is SignUpLoading,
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
