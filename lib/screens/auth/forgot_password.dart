import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/generated/auth/mutations.gql.dart';
import 'package:thelivry_mobile_app/graphql/client.dart';
import 'package:thelivry_mobile_app/screens/auth/login.dart';
import 'package:thelivry_mobile_app/screens/auth/reset_password.dart';
import 'package:thelivry_mobile_app/widgets/appbar/appbar_wt.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/input/input.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});
  static const route = '/auth/forgot-password';

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  String _email = '';
  bool _isLoading = false;
  bool disableVerify = false;

  void _sendCode() async {
    if (_email.isEmpty) return;
    setState(() => _isLoading = true);

    final res = await client.mutate$ForgotPassword(
      Options$Mutation$ForgotPassword(
        variables: Variables$Mutation$ForgotPassword(
          email: _email,
        ),
      ),
    );
    setState(() => _isLoading = false);
    if (!res.hasException) {
      if (mounted) {
        Navigator.of(context).pushNamed(
          ResetPasswordScreen.route,
          arguments: {'email': _email},
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWithTitle(),
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(FocusNode());
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 40,
          ),
          child: Column(
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 200,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: Text(
                        'Reset Password',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    const SizedBox(height: 40),
                    Text(
                      textAlign: TextAlign.center,
                      'Enter the code sent to the email below to reset your password',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Input(
                          onChanged: (val) {
                            setState(() {
                              _email = val;
                            });
                          },
                          keyboardType: TextInputType.emailAddress,
                          prefixIcon: Icon(
                            Icons.mail,
                            size: 14,
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ],
                ),
                Column(
                  spacing: 10,
                  children: [
                    Button(
                      text: 'Send code',
                      onPressed: () => _sendCode(),
                      loading: _isLoading,
                    ),
                    Text.rich(
                      style: Theme.of(context).textTheme.bodyLarge,
                      TextSpan(
                        text: 'Back to Login',
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.of(context).pushNamed(
                              LoginScreen.route,
                            );
                          },
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ]),
        ),
      ),
    );
  }
}
