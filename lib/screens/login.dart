import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_applogin/providers/auth_provider.dart';
import 'package:flutter_applogin/screens/reset_password.dart';
import 'package:flutter_applogin/screens/signup.dart';
import 'package:flutter_applogin/theme.dart';
import 'package:flutter_applogin/widgets/login_form.dart';
import 'package:flutter_applogin/widgets/login_option.dart';
import 'package:flutter_applogin/widgets/primary_button.dart';
import 'package:flutter_applogin/utils/helpers.dart';
// ignore: unused_import
import 'package:flutter_applogin/utils/validators.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final result = await authProvider.login(
      _emailController.text.trim(),
      _passwordController.text,
    );

    setState(() => _isLoading = false);

    if (result['success'] == true) {
      Helpers.showToast('Login successful!');
      // ignore: use_build_context_synchronously
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      // ignore: use_build_context_synchronously
      Helpers.showErrorDialog(context, result['message']);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: kDefaultPadding,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 120),
                Text("Welcome Back", style: titleText),
                const SizedBox(height: 5),
                Row(
                  children: [
                    Text("New to this app?", style: subTitle),
                    const SizedBox(width: 5),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const SignUpScreen()),
                        );
                      },
                      child: Text(
                        "Sign Up",
                        style: textButton.copyWith(
                          decoration: TextDecoration.underline,
                          decorationThickness: 1,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                LoginForm(
                  emailController: _emailController,
                  passwordController: _passwordController,
                ),
                const SizedBox(height: 20),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ResetPasswordScreen(),
                      ),
                    );
                  },
                  child: Text(
                    "Forgot password?",
                    style: TextStyle(
                      color: kZambeziColor,
                      fontSize: 14,
                      decoration: TextDecoration.underline,
                      decorationThickness: 1,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                PrimaryButton(
                  buttonText: "Log In",
                  onPressed: _isLoading ? null : _login,
                  isLoading: _isLoading,
                ),
                const SizedBox(height: 20),
                Text(
                  "Or log in with:",
                  style: subTitle.copyWith(color: kBlackColor),
                ),
                const SizedBox(height: 20),
                const LoginOption(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}