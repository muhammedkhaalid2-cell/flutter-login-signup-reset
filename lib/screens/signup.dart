import 'package:flutter/material.dart';
import 'package:flutter_applogin/screens/login.dart';
import 'package:provider/provider.dart';
import 'package:flutter_applogin/providers/auth_provider.dart';
import 'package:flutter_applogin/theme.dart';
import 'package:flutter_applogin/widgets/checkbox.dart';
import 'package:flutter_applogin/widgets/login_option.dart';
import 'package:flutter_applogin/widgets/primary_button.dart';
import 'package:flutter_applogin/widgets/signup_form.dart';
import 'package:flutter_applogin/utils/helpers.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _SignUpScreenState createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  
  bool _termsAccepted = false;
  bool _ageVerified = false;
  bool _isLoading = false;

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;
    if (!_termsAccepted) {
      Helpers.showToast('Please accept terms and conditions', isError: true);
      return;
    }
    if (!_ageVerified) {
      Helpers.showToast('You must be at least 18 years old', isError: true);
      return;
    }

    // تأكيد تطابق كلمة المرور
    if (_passwordController.text != _confirmPasswordController.text) {
      Helpers.showToast('Passwords do not match', isError: true);
      return;
    }

    setState(() => _isLoading = true);
    
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final result = await authProvider.register(
      _firstNameController.text.trim(),
      _lastNameController.text.trim(),
      _emailController.text.trim(),
      _phoneController.text.trim(),
      _passwordController.text,
      _confirmPasswordController.text, // إرسال تأكيد الباسوورد
      _termsAccepted, // إرسال قبول الشروط
      _ageVerified, // إرسال العمر
    );

    setState(() => _isLoading = false);

    if (result['success'] == true) {
      // ignore: use_build_context_synchronously
      Helpers.showSuccessDialog(context, 'Registration successful! Please login.');
      Navigator.pushReplacement(
        // ignore: use_build_context_synchronously
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    } else {
      // ignore: use_build_context_synchronously
      Helpers.showErrorDialog(context, result['message']);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 70),
              Padding(
                padding: kDefaultPadding,
                child: Text("Create Account", style: titleText),
              ),
              const SizedBox(height: 5),
              Padding(
                padding: kDefaultPadding,
                child: Row(
                  children: [
                    Text("Already a member?", style: subTitle),
                    const SizedBox(width: 5),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => const LoginScreen()),
                        );
                      },
                      child: Text(
                        "Log In",
                        style: textButton.copyWith(
                          decoration: TextDecoration.underline,
                          decorationThickness: 1,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: kDefaultPadding,
                child: SignUpForm(
                  firstNameController: _firstNameController,
                  lastNameController: _lastNameController,
                  emailController: _emailController,
                  phoneController: _phoneController,
                  passwordController: _passwordController,
                  confirmPasswordController: _confirmPasswordController, // إضافة هذا
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: kDefaultPadding,
                child: CheckBox(
                  text: "Agree to terms and conditions.",
                  value: _termsAccepted,
                  onChanged: (value) => setState(() => _termsAccepted = value),
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: kDefaultPadding,
                child: CheckBox(
                  text: "I have at least 18 years old.",
                  value: _ageVerified,
                  onChanged: (value) => setState(() => _ageVerified = value),
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: kDefaultPadding,
                child: PrimaryButton(
                  buttonText: "Sign Up",
                  onPressed: _isLoading ? null : _register,
                  isLoading: _isLoading,
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: kDefaultPadding,
                child: Text(
                  "Or log in with:",
                  style: subTitle.copyWith(color: kBlackColor),
                ),
              ),
              const SizedBox(height: 20),
              const Padding(padding: kDefaultPadding, child: LoginOption()),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}