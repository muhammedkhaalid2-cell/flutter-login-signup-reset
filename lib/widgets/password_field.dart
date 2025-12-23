import 'package:flutter/material.dart';
import 'package:flutter_applogin/theme.dart';

class PasswordField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String? Function(String?)? validator;
  final bool showStrengthIndicator;

  const PasswordField({
    super.key,
    required this.controller,
    this.label = "Password",
    this.validator,
    this.showStrengthIndicator = false,
  });

  @override
  // ignore: library_private_types_in_public_api
  _PasswordFieldState createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _isObscure = true;
  double _strength = 0;

  void _checkPasswordStrength(String value) {
    if (value.isEmpty) {
      setState(() => _strength = 0);
      return;
    }

    double strength = 0;
    if (value.length >= 8) strength += 0.25;
    if (RegExp(r'[A-Z]').hasMatch(value)) strength += 0.25;
    if (RegExp(r'[a-z]').hasMatch(value)) strength += 0.25;
    if (RegExp(r'[0-9]').hasMatch(value)) strength += 0.25;

    setState(() => _strength = strength);
  }

  Color _getStrengthColor() {
    if (_strength < 0.25) return Colors.red;
    if (_strength < 0.5) return Colors.orange;
    if (_strength < 0.75) return Colors.yellow;
    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: widget.controller,
          obscureText: _isObscure,
          onChanged: widget.showStrengthIndicator ? _checkPasswordStrength : null,
          decoration: InputDecoration(
            labelText: widget.label,
            labelStyle: TextStyle(color: kTextFieldColor),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: kPrimaryColor),
            ),
            prefixIcon: Icon(Icons.lock, color: kPrimaryColor),
            suffixIcon: IconButton(
              onPressed: () {
                setState(() {
                  _isObscure = !_isObscure;
                });
              },
              icon: Icon(
                _isObscure ? Icons.visibility_off : Icons.visibility,
                color: kTextFieldColor,
              ),
            ),
          ),
          validator: widget.validator,
        ),
        if (widget.showStrengthIndicator && widget.controller.text.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Column(
              children: [
                LinearProgressIndicator(
                  value: _strength,
                  backgroundColor: kDarkGreyColor,
                  color: _getStrengthColor(),
                  minHeight: 4,
                ),
                const SizedBox(height: 4),
                Text(
                  _getStrengthText(),
                  style: TextStyle(
                    color: _getStrengthColor(),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  String _getStrengthText() {
    if (_strength < 0.25) return "Weak";
    if (_strength < 0.5) return "Fair";
    if (_strength < 0.75) return "Good";
    return "Strong";
  }
}