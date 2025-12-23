import 'package:flutter/material.dart';
import 'package:flutter_applogin/theme.dart';

class PrimaryButton extends StatelessWidget {
  final String buttonText;
  final VoidCallback? onPressed;
  final bool isLoading;

  const PrimaryButton({
    super.key,
    required this.buttonText,
    this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.08,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: onPressed == null ? kDarkGreyColor : kPrimaryColor,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onPressed,
          child: Center(
            child: isLoading
                ? const CircularProgressIndicator(color: kWhiteColor)
                : Text(
                    buttonText,
                    style: textButton.copyWith(color: kWhiteColor),
                  ),
          ),
        ),
      ),
    );
  }
}