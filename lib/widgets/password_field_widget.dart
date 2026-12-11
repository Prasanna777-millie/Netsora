import 'package:flutter/material.dart';
import 'app_colors_widget.dart';
import 'custom_text_field_widget.dart';

class PasswordFieldWidget extends StatefulWidget {
  final String label;
  final String hintText;
  final TextEditingController controller;
  final String? Function(String?)? validator;

  const PasswordFieldWidget({
    super.key,
    required this.label,
    required this.hintText,
    required this.controller,
    this.validator,
  });

  @override
  State<PasswordFieldWidget> createState() =>
      _PasswordFieldWidgetState();
}

class _PasswordFieldWidgetState
    extends State<PasswordFieldWidget> {
  bool hidePassword = true;

  @override
  Widget build(BuildContext context) {
    return CustomTextFieldWidget(
      label: widget.label,
      hintText: widget.hintText,
      controller: widget.controller,
      prefixIcon: Icons.lock_outline,
      obscureText: hidePassword,
      validator: widget.validator,

      suffixIcon: IconButton(
        onPressed: () {
          setState(() {
            hidePassword = !hidePassword;
          });
        },

        icon: Icon(
          hidePassword
              ? Icons.visibility_off_outlined
              : Icons.visibility_outlined,
          color: AppColors.subtitle,
        ),
      ),
    );
  }
}