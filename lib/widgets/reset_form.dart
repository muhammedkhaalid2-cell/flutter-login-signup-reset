// import 'package:flutter/material.dart';
// import 'package:flutter_applogin/theme.dart';
// import 'package:flutter_applogin/utils/validators.dart';

// class ResetForm extends StatelessWidget {
//   final TextEditingController emailController;

//   const ResetForm({super.key, required this.emailController});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.only(top: 20),
//       child: TextFormField(
//         controller: emailController,
//         keyboardType: TextInputType.emailAddress,
//         decoration: InputDecoration(
//           hintText: "Email",
//           hintStyle: TextStyle(color: kTextFieldColor),
//           focusedBorder: UnderlineInputBorder(
//             borderSide: BorderSide(color: kPrimaryColor),
//           ),
//           prefixIcon: Icon(Icons.email, color: kPrimaryColor),
//         ),
//         validator: Validators.validateEmail,
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_applogin/theme.dart';
import 'package:flutter_applogin/utils/validators.dart';

class ResetForm extends StatelessWidget {
  final TextEditingController emailController;
  final String? Function(String?)? customValidator; // إضافة هذا الباراميتر

  const ResetForm({
    super.key, 
    required this.emailController,
    this.customValidator, // إضافة هنا
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: TextFormField(
        controller: emailController,
        keyboardType: TextInputType.emailAddress,
        autovalidateMode: AutovalidateMode.onUserInteraction, // ← إضافة هذا السطر
        decoration: InputDecoration(
          hintText: "Email",
          hintStyle: TextStyle(color: kTextFieldColor),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: kPrimaryColor),
          ),
          prefixIcon: Icon(Icons.email, color: kPrimaryColor),
          errorStyle: TextStyle( // ← إضافة style للأخطاء
            color: Colors.red,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
        // استخدم الـ customValidator لو موجود، وإلا استخدم الافتراضي
        validator: customValidator ?? Validators.validateEmail,
      ),
    );
  }
}