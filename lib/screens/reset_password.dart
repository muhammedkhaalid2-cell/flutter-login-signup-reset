import 'package:flutter/material.dart';
import 'package:flutter_applogin/screens/login.dart';
import 'package:provider/provider.dart';
import 'package:flutter_applogin/providers/auth_provider.dart';
import 'package:flutter_applogin/theme.dart';
import 'package:flutter_applogin/widgets/primary_button.dart';
import 'package:flutter_applogin/widgets/reset_form.dart';
import 'package:flutter_applogin/utils/helpers.dart';
// ignore: unused_import
import 'package:flutter_applogin/utils/validators.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _ResetPasswordScreenState createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  bool _isLoading = false;
  bool _isSuccess = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _resetPassword() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
      _isSuccess = false;
    });

    try {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      final result = await authProvider.resetPassword(_emailController.text.trim());

      setState(() => _isLoading = false);

      if (result['success'] == true) {
        setState(() => _isSuccess = true);
        Helpers.showToast('Password reset email sent successfully!');
        
        // الانتقال تلقائياً بعد 3 ثواني
        Future.delayed(const Duration(seconds: 3), () {
          Navigator.pushReplacement(
            // ignore: use_build_context_synchronously
            context,
            MaterialPageRoute(builder: (context) => const LoginScreen()),
          );
        });
      } else {
        // ignore: use_build_context_synchronously
        Helpers.showErrorDialog(context, result['message']);
      }
    } catch (e) {
      setState(() => _isLoading = false);
      // ignore: use_build_context_synchronously
      Helpers.showErrorDialog(context, e.toString());
    }
  }

  void _goToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: kDefaultPadding,
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Back Button
                  _buildBackButton(),
                  
                  // Spacing
                  const SizedBox(height: 80),
                  
                  // Title Section
                  _buildTitleSection(),
                  
                  // Spacing
                  const SizedBox(height: 10),
                  
                  // Instructions
                  _buildInstructions(),
                  
                  // Spacing
                  const SizedBox(height: 20),
                  
                  // Reset Form or Success Message
                  _isSuccess ? _buildSuccessMessage() : _buildResetForm(),
                  
                  // Spacing
                  const SizedBox(height: 40),
                  
                  // Action Buttons
                  _isSuccess ? _buildSuccessButtons() : _buildResetButton(),
                  
                  // Spacing
                  const SizedBox(height: 20),
                  
                  // Additional Help
                  _buildAdditionalHelp(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBackButton() {
    return IconButton(
      onPressed: _goToLogin,
      icon: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          // ignore: deprecated_member_use
          color: kPrimaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          Icons.arrow_back_ios_new,
          color: kPrimaryColor,
          size: 20,
        ),
      ),
    );
  }

  Widget _buildTitleSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Reset Password",
          style: titleText.copyWith(
            fontSize: 36,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 5),
        Container(
          width: 60,
          height: 4,
          decoration: BoxDecoration(
            color: kPrimaryColor,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ],
    );
  }

  Widget _buildInstructions() {
    return Text(
      "Please enter your email address and we will send you a link to reset your password.",
      style: subTitle.copyWith(
        fontWeight: FontWeight.w600,
        fontSize: 16,
        height: 1.5,
      ),
      textAlign: TextAlign.start,
    );
  }

  Widget _buildResetForm() {
    return Column(
      children: [
        ResetForm(emailController: _emailController),
        const SizedBox(height: 20),
        // Email Validation Tips
        _buildEmailTips(),
      ],
    );
  }

  Widget _buildEmailTips() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        // ignore: deprecated_member_use
        color: kSecondaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(
            Icons.info_outline,
            color: kSecondaryColor,
            size: 20,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              "Make sure to enter the email you used during registration.",
              style: TextStyle(
                color: kSecondaryColor,
                fontSize: 12,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuccessMessage() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        // ignore: deprecated_member_use
        color: Colors.green.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        // ignore: deprecated_member_use
        border: Border.all(color: Colors.green.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(
            Icons.check_circle,
            color: Colors.green,
            size: 60,
          ),
          const SizedBox(height: 20),
          Text(
            "Email Sent Successfully!",
            style: TextStyle(
              color: Colors.green,
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "We have sent password reset instructions to:",
            style: TextStyle(
              color: kZambeziColor,
              fontSize: 16,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          Text(
            _emailController.text,
            style: TextStyle(
              color: kPrimaryColor,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 15),
          Text(
            "Please check your email and follow the instructions to reset your password.",
            style: TextStyle(
              color: kZambeziColor,
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.timer_outlined,
                color: kSecondaryColor,
                size: 16,
              ),
              const SizedBox(width: 5),
              Text(
                "Redirecting to login in 3 seconds...",
                style: TextStyle(
                  color: kSecondaryColor,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildResetButton() {
    return Column(
      children: [
        PrimaryButton(
          buttonText: "Reset Password",
          onPressed: _isLoading ? null : _resetPassword,
          isLoading: _isLoading,
        ),
        const SizedBox(height: 15),
        // Alternative Option
        _buildAlternativeOption(),
      ],
    );
  }

  Widget _buildAlternativeOption() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Remember your password? ",
          style: TextStyle(
            color: kZambeziColor,
            fontSize: 14,
          ),
        ),
        GestureDetector(
          onTap: _goToLogin,
          child: Text(
            "Log In",
            style: TextStyle(
              color: kPrimaryColor,
              fontSize: 14,
              fontWeight: FontWeight.w700,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSuccessButtons() {
    return Column(
      children: [
        // Check Email Button
        PrimaryButton(
          buttonText: "Open Email App",
          onPressed: () {
            Helpers.showToast('Opening email app...');
          },
        ),
        const SizedBox(height: 15),
        
        // Back to Login Button
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.08,
          width: double.infinity,
          child: OutlinedButton(
            onPressed: _goToLogin,
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: kPrimaryColor),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: Text(
              "Back to Login",
              style: textButton,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAdditionalHelp() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        // ignore: deprecated_member_use
        color: kZambeziColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.help_outline,
                color: kPrimaryColor,
                size: 20,
              ),
              const SizedBox(width: 10),
              Text(
                "Need Help?",
                style: TextStyle(
                  color: kPrimaryColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            "If you don't receive the email within 5 minutes, please check your spam folder or try again.",
            style: TextStyle(
              color: kZambeziColor,
              fontSize: 13,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: () {
              Helpers.showToast('Contact support feature coming soon');
            },
            child: Row(
              children: [
                Text(
                  "Contact Support",
                  style: TextStyle(
                    color: kPrimaryColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.underline,
                  ),
                ),
                const SizedBox(width: 5),
                Icon(
                  Icons.arrow_forward,
                  color: kPrimaryColor,
                  size: 16,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}