import 'package:flutter/material.dart';
import 'package:flutter_applogin/theme.dart';
import 'package:flutter_applogin/utils/validators.dart';

class SignUpForm extends StatefulWidget {
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController emailController;
  final TextEditingController phoneController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;

  const SignUpForm({
    super.key,
    required this.firstNameController,
    required this.lastNameController,
    required this.emailController,
    required this.phoneController,
    required this.passwordController,
    required this.confirmPasswordController,
  });

  @override
  // ignore: library_private_types_in_public_api
  _SignUpFormState createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  bool _isObscure = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildInputForm("First Name", false, widget.firstNameController,
            validator: (value) => Validators.validateName(value, "First Name")),
        const SizedBox(height: 10),
        _buildInputForm("Last Name", false, widget.lastNameController,
            validator: (value) => Validators.validateName(value, "Last Name")),
        const SizedBox(height: 10),
        _buildInputForm("Email", false, widget.emailController,
            validator: Validators.validateEmail),
        const SizedBox(height: 10),
        _buildInputForm("Phone", false, widget.phoneController,
            validator: Validators.validatePhone),
        const SizedBox(height: 10),
        _buildInputForm("Password", true, widget.passwordController,
            validator: Validators.validatePassword),
        const SizedBox(height: 10),
        _buildInputForm("Confirm Password", true, widget.confirmPasswordController,
            validator: (value) => Validators.validateConfirmPassword(
                widget.passwordController.text, value)),
      ],
    );
  }

  Widget _buildInputForm(
    String label,
    bool isPassword,
    TextEditingController controller, {
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: isPassword ? _isObscure : false,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: kTextFieldColor),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: kPrimaryColor),
        ),
        prefixIcon: Icon(_getIcon(label), color: kPrimaryColor),
        suffixIcon: isPassword
            ? IconButton(
                onPressed: () {
                  setState(() {
                    _isObscure = !_isObscure;
                  });
                },
                icon: Icon(
                  _isObscure ? Icons.visibility_off : Icons.visibility,
                  color: kTextFieldColor,
                ),
              )
            : null,
      ),
      validator: validator,
    );
  }

  IconData _getIcon(String label) {
    switch (label) {
      case "First Name":
        return Icons.person;
      case "Last Name":
        return Icons.person_outline;
      case "Email":
        return Icons.email;
      case "Phone":
        return Icons.phone;
      case "Password":
        return Icons.lock;
      case "Confirm Password":
        return Icons.lock_outline;
      default:
        return Icons.text_fields;
    }
  }
}