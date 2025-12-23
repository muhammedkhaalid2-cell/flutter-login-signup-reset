import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class LoginOption extends StatelessWidget {
  const LoginOption({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _BuildButton(
          icon: FontAwesomeIcons.facebook,
          textButton: "Facebook",
          color: const Color(0xFF3B5998),
          onPressed: () {
          },
        ),
        _BuildButton(
          icon: FontAwesomeIcons.google,
          textButton: "Google",
          color: const Color(0xFFDB4437),
          onPressed: () {
          },
        ),
      ],
    );
  }
}

class _BuildButton extends StatelessWidget {
  final IconData icon;
  final String textButton;
  final Color color;
  final VoidCallback onPressed;

  const _BuildButton({
    required this.icon,
    required this.textButton,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    var mediaQuery = MediaQuery.of(context).size;
    return SizedBox(
      height: mediaQuery.height * 0.06,
      width: mediaQuery.width * 0.36,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: FaIcon(icon, color: color, size: 20),
        label: Text(
          textButton,
          style: TextStyle(color: color),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: BorderSide(color: color),
          ),
        ),
      ),
    );
  }
}