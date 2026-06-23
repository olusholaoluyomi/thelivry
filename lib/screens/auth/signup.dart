import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thelivry_mobile_app/generated/auth/mutations.gql.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/graphql/client.dart';
import 'package:thelivry_mobile_app/providers/auth.dart';
import 'package:thelivry_mobile_app/screens/auth/login.dart';
import 'package:thelivry_mobile_app/screens/auth/verify.dart';
import 'package:thelivry_mobile_app/widgets/auth/google.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/input/input.dart';
import 'package:thelivry_mobile_app/widgets/password/password_test.dart';

class SignUpScreen extends ConsumerStatefulWidget {
  const SignUpScreen({super.key});
  static const route = '/auth/signup';

  @override
  ConsumerState<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends ConsumerState<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  String _firstName = '';
  String _lastName = '';
  String _email = '';
  String _phone = '';
  String _password = '';
  bool _pword = true;
  bool _isLoading = false;

  void _signUp() async {
    FocusScope.of(context).requestFocus(FocusNode());
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      ref.read(authProvider.notifier).set(
            email: _email,
            phone: _phone,
          );

      setState(() {
        _isLoading = true;
      });
      final res = await client.mutate$Register(
        Options$Mutation$Register(
          variables: Variables$Mutation$Register(
            registerInput: Input$RegisterInput(
              email: _email,
              firstName: _firstName,
              lastName: _lastName,
              password: _password,
              phoneNumber: _phone,
            ),
          ),
        ),
      );
      setState(() {
        _isLoading = false;
      });
      if (!res.hasException) {
        if (mounted) {
          Navigator.of(context).pushNamed(VerifyScreen.route);
        }
      }

      // else {
      //   if (mounted) {
      //     ScaffoldMessenger.of(context).showSnackBar(
      //       SnackBar(content: Text(res.error ?? '')),
      //     );
      //   }
      // }
    }
  }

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

  @override
  Widget build(BuildContext context) {
    // bool isIOS = Theme.of(context).platform == TargetPlatform.iOS;

    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(size: 24),
      ),
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(FocusNode());
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(
            left: 15,
            right: 15,
            top: 10,
            bottom: 50,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/icons/icon-144.png',
                    width: 60,
                    height: 60,
                  ),
                ],
              ),
              const SizedBox(height: 50),
              Text(
                'Create an Account',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 5),
              Text(
                'Sign Up Today and Make Every Delivery Effortless',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 40),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    Input(
                      prefixIcon: Icon(
                        Icons.person,
                        size: 20,
                      ),
                      hintText: 'Enter First Name',
                      // labelText: 'Enter First Name',
                      validator: (value) {
                        if (value == null ||
                            value.isEmpty ||
                            value.trim().length <= 1) {
                          return 'Required';
                        }
                        return null;
                      },
                      onSaved: (value) {
                        _firstName = value!;
                      },
                    ),
                    const SizedBox(height: 20),
                    Input(
                      prefixIcon: Icon(
                        Icons.person,
                        size: 20,
                      ),
                      hintText: 'Enter Last Name',
                      validator: (value) {
                        if (value == null ||
                            value.isEmpty ||
                            value.trim().length <= 1) {
                          return 'Required';
                        }
                        return null;
                      },
                      onSaved: (value) {
                        _lastName = value!;
                      },
                    ),
                    const SizedBox(height: 20),
                    Input(
                      prefixIcon: Icon(
                        Icons.mail,
                        size: 20,
                      ),
                      hintText: 'Enter your Email',
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null ||
                            value.isEmpty ||
                            value.trim().length <= 1) {
                          return 'Required';
                        }
                        return null;
                      },
                      onSaved: (value) {
                        _email = value!;
                      },
                    ),
                    const SizedBox(height: 20),
                    Input(
                      prefixIcon: Icon(
                        Icons.call,
                        size: 20,
                      ),
                      hintText: 'Enter your Phone number',
                      keyboardType: TextInputType.phone,
                      validator: (value) {
                        if (value == null ||
                            value.isEmpty ||
                            value.trim().length <= 1) {
                          return 'Required';
                        }
                        return null;
                      },
                      onSaved: (value) {
                        _phone = value!;
                      },
                    ),
                    const SizedBox(height: 20),
                    Input(
                      obscureText: _pword,
                      prefixIcon: Icon(
                        Icons.lock,
                        size: 20,
                      ),
                      keyboardType: TextInputType.visiblePassword,
                      textInputAction: TextInputAction.done,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _pword ? Icons.visibility : Icons.visibility_off,
                          size: 20,
                        ),
                        onPressed: () {
                          setState(() {
                            _pword = !_pword;
                          });
                        },
                      ),
                      hintText: 'Password',
                      onChanged: (val) {
                        setState(() => _password = val);
                        _testPassword(val);
                      },
                      validator: (value) {
                        if (value == null ||
                            value.isEmpty ||
                            value.trim().length <= 1) {
                          return 'Required';
                        }

                        if (!_testPassword(value)) {
                          return "your password is weak";
                        }

                        return null;
                      },
                      onSaved: (value) {
                        _password = value!;
                      },
                    ),
                    if (_password != '') ...[
                      const SizedBox(height: 10),
                      PasswordTest(match: _match),
                    ],
                    const SizedBox(height: 20),
                    Button(
                      text: 'Sign Up',
                      loading: _isLoading,
                      onPressed: _signUp,
                    )
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'OR',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: const Color(0xFFCBCDCB),
                    ),
              ),
              const SizedBox(height: 20),
              const GoogleAuth(),
              const SizedBox(height: 20),
              // if (isIOS) ...[
              //   const AppleAuth(),
              //   const SizedBox(height: 20),
              // ],
              Text.rich(
                style: Theme.of(context).textTheme.bodyMedium,
                TextSpan(
                  text: 'Already have an account? ',
                  children: [
                    TextSpan(
                      text: 'Log in',
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Navigator.of(
                            context,
                          ).pushNamed(
                            LoginScreen.route,
                          );
                        },
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    )
                  ],
                ),
              ),
              const SizedBox(height: 80),
              SizedBox(
                width: 210,
                child: Text.rich(
                  style: Theme.of(context).textTheme.bodySmall,
                  TextSpan(
                    text: 'By signing up a new account, you agree to our ',
                    children: [
                      TextSpan(
                        text: 'Terms & Conditions',
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.of(
                              context,
                            ).pushNamed(
                              LoginScreen.route,
                            );
                          },
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.secondary,
                          decorationColor:
                              Theme.of(context).colorScheme.secondary,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                      const TextSpan(text: ' and '),
                      TextSpan(
                        text: 'Privacy Policy',
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.of(
                              context,
                            ).pushNamed(
                              LoginScreen.route,
                            );
                          },
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.secondary,
                          decorationColor:
                              Theme.of(context).colorScheme.secondary,
                          decoration: TextDecoration.underline,
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
