class LoginRequest {
  final String email;
  final String password;

  LoginRequest({required this.email, required this.password});

  Map<String, dynamic> toJson() {
    return {
      'Email': email,
      'Password': password,
    };
  }
}

class RegisterRequest {
  final String firstName;
  final String lastName;
  final String email;
  final String phoneNumber; 
  final String password;
  final String confirmPassword;
  final bool agreeToTerms;
  final bool isAbove18;

  RegisterRequest({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phoneNumber,
    required this.password,
    required this.confirmPassword,
    required this.agreeToTerms, // إضافة
    required this.isAbove18, // إضافة
  });

  Map<String, dynamic> toJson() {
    return {
      'FirstName': firstName,
      'LastName': lastName,
      'Email': email,
      'PhoneNumber': phoneNumber,
      'Password': password,
      'ConfirmPassword': confirmPassword,
      'AgreeToTerms': agreeToTerms,
      'IsAbove18': isAbove18,
    };
  }
}

class ResetPasswordRequest {
  final String email;

  ResetPasswordRequest({required this.email});

  Map<String, dynamic> toJson() {
    return {
      'Email': email,
    };
  }
}