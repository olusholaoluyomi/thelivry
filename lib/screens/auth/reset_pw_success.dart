import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/screens/auth/login.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';

class ResetPWSuccessScreen extends StatefulWidget {
  const ResetPWSuccessScreen({super.key});
  static const route = '/auth/reset-success';

  @override
  State<ResetPWSuccessScreen> createState() => _ResetPWSuccessScreenState();
}

class _ResetPWSuccessScreenState extends State<ResetPWSuccessScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   iconTheme: const IconThemeData(size: 24),
      // ),
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(FocusNode());
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 60),
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
            spacing: 200,
            children: [
              Column(
                children: [
                  SizedBox(height: 100),
                  Image.asset(
                    'assets/images/pw-reset-success.png',
                    width: 154,
                    height: 154,
                  ),
                  SizedBox(height: 30),
                  SizedBox(
                    width: 300,
                    child: Text(
                      'Password Reset Successfull',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    width: 300,
                    child: Text(
                      'Well-done!!! you have successfully reset your password on the application',
                      style: Theme.of(context).textTheme.bodyLarge,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
              Button(
                text: 'Back to Login',
                onPressed: () {
                  Navigator.of(context).pushNamed(
                    LoginScreen.route,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
