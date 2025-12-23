import 'package:flutter/material.dart';
import 'package:flutter_applogin/theme.dart';

class CheckBox extends StatelessWidget {
  final String text;
  final bool value;
  final ValueChanged<bool> onChanged;

  const CheckBox({
    super.key,
    required this.text,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: Row(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: kDarkGreyColor),
              color: value ? kPrimaryColor : Colors.transparent,
            ),
            child: value
                ? const Icon(Icons.check, size: 17, color: Colors.white)
                : null,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: kBlackColor,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}