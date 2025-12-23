import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_applogin/providers/auth_provider.dart';
import 'package:flutter_applogin/theme.dart';
import 'package:flutter_applogin/widgets/primary_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final user = authProvider.user;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await authProvider.logout();
              // ignore: use_build_context_synchronously
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),
      body: Padding(
        padding: kDefaultPadding,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 100,
              ),
              const SizedBox(height: 20),
              Text(
                'Welcome!',
                style: titleText.copyWith(fontSize: 40),
              ),
              const SizedBox(height: 10),
              if (user != null) ...[
                Text(
                  '${user.firstName} ${user.lastName}',
                  style: subTitle.copyWith(fontSize: 24),
                ),
                const SizedBox(height: 5),
                Text(
                  user.email,
                  style: TextStyle(
                    color: kSecondaryColor,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  user.phoneNumber,
                  style: TextStyle(
                    color: kDarkGreyColor,
                    fontSize: 16,
                  ),
                ),
              ],
              const SizedBox(height: 30),
              PrimaryButton(
                buttonText: "Go to Dashboard",
                onPressed: () {
                  // اضافة شاشة الداشبورد هنا
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}