import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/generated/auth/mutations.gql.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/graphql/client.dart';
import 'package:thelivry_mobile_app/screens/auth/login.dart';
import 'package:thelivry_mobile_app/screens/auth/reset_pw_success.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/input/input.dart';
import 'package:thelivry_mobile_app/widgets/password/password_test.dart';
import 'package:thelivry_mobile_app/widgets/input/pin.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});
  static const route = '/auth/reset-password';

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  String _pword = '';
  bool _ispword = true;
  bool _isLoading = false;
  bool disableVerify = false;
  final _formKey = GlobalKey<FormState>();

  String _otp = '';

  final List<int> _match = [0, 0, 0, 0, 0];

  bool _testPassword(String value) {
    final hasUppercase = RegExp(r'[A-Z]').hasMatch(value);
    final hasLowercase = RegExp(r'[a-z]').hasMatch(value);
    final hasNumber = RegExp(r'\d').hasMatch(value);
    final hasSpecialChar =
        RegExp(r'[!@#\$%^&*(),.?":{}|<>_\-\\/~`+=\[\];]').hasMatch(value);

    if (value.length >= 8) {
      setState(() => _match[0] = 1);
    } else {
      setState(() => _match[0] = 0);
    }
    if (hasLowercase) {
      setState(() => _match[1] = 1);
    } else {
      setState(() => _match[1] = 0);
    }
    if (hasUppercase) {
      setState(() => _match[2] = 1);
    } else {
      setState(() => _match[2] = 0);
    }
    if (hasNumber) {
      setState(() => _match[3] = 1);
    } else {
      setState(() => _match[3] = 0);
    }
    if (hasSpecialChar) {
      setState(() => _match[4] = 1);
    } else {
      setState(() => _match[4] = 0);
    }

    return hasUppercase &&
        hasLowercase &&
        hasSpecialChar &&
        hasNumber &&
        value.length >= 8;
  }

  void _resetPassword(String email) async {
    if (_pword.isEmpty) return;
    setState(() => _isLoading = true);

    final res = await client.mutate$ResetPassword(
      Options$Mutation$ResetPassword(
        variables: Variables$Mutation$ResetPassword(
          resetPasswordInput: Input$ResetPasswordInput(
            email: email,
            otp: _otp,
            password: _pword,
          ),
        ),
      ),
    );
    setState(() => _isLoading = false);
    if (!res.hasException) {
      if (mounted) {
        Navigator.of(context).pushNamed(
          ResetPWSuccessScreen.route,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map;

    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(size: 24),
      ),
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
                        'New Password',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    const SizedBox(height: 40),
                    Form(
                      key: _formKey,
                      child: PinInput(
                        onCompleted: (val) {
                          setState(() => _otp = val);
                        },
                        onChange: (val) {},
                      ),
                    ),
                    const SizedBox(height: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Input(
                          onChanged: (val) {
                            setState(() {
                              _pword = val;
                            });
                            _testPassword(val);
                          },
                          keyboardType: TextInputType.visiblePassword,
                          obscureText: _ispword,
                          hintText: 'Enter new password',
                          prefixIcon: Icon(
                            Icons.lock,
                            size: 14,
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _ispword
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              size: 14,
                            ),
                            onPressed: () {
                              setState(() {
                                _ispword = !_ispword;
                              });
                            },
                          ),
                        ),
                        const SizedBox(height: 10),
                        PasswordTest(match: _match),
                      ],
                    ),
                  ],
                ),
                Column(
                  spacing: 10,
                  children: [
                    Button(
                      text: 'Reset Password',
                      onPressed: () => _resetPassword(args['email']),
                      loading: _isLoading,
                      disabled: _isLoading || !_testPassword(_pword),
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
