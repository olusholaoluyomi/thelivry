import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thelivry_mobile_app/generated/auth/mutations.gql.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/graphql/client.dart';
import 'package:thelivry_mobile_app/layout/home.dart';
import 'package:thelivry_mobile_app/providers/home.dart';
import 'package:thelivry_mobile_app/widgets/appbar/appbar_wt.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/input/input.dart';
import 'package:thelivry_mobile_app/widgets/password/password_test.dart';
import 'package:thelivry_mobile_app/widgets/toast/toast.dart';

class ChangePasswordScreen extends ConsumerStatefulWidget {
  const ChangePasswordScreen({super.key});
  static const route = '/change-password';

  @override
  ConsumerState<ChangePasswordScreen> createState() =>
      _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends ConsumerState<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();

  String _opassword = '';
  String _password = '';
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

  bool _pword = true;
  bool _opword = true;
  bool _rpword = true;

  bool _isLoading = false;

  void _changePassword(bool isSocial) async {
    FocusScope.of(context).requestFocus(FocusNode());
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      setState(() {
        _isLoading = true;
      });
      final res = isSocial
          ? await client.mutate$CreatePassword(
              Options$Mutation$CreatePassword(
                variables: Variables$Mutation$CreatePassword(
                  password: _password,
                ),
              ),
            )
          : await client.mutate$ChangePassword(
              Options$Mutation$ChangePassword(
                variables: Variables$Mutation$ChangePassword(
                    newPassword: _password, oldPassword: _opassword),
              ),
            );
      setState(() {
        _isLoading = false;
      });
      if (!res.hasException) {
        if (mounted) {
          ToastService().show(
            context: context,
            message: 'Password Change successfull',
            type: ToastType.success,
          );
          Navigator.of(context).pushNamed(HomeLayout.route);
        }
      }

      // else {
      //   if (mounted) {
      //     ToastService().show(
      //       context: context,
      //       message: res.error ?? '',
      //       type: ToastType.error,
      //     );
      //   }
      // }
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(userProvider);
    final isSocial = user != null &&
        user.accountTypes.length == 1 &&
        user.accountTypes[0] == Enum$AccountType.GOOGLE;

    return Scaffold(
      appBar: isSocial
          ? AppBarWithTitle(title: 'Set Your Password')
          : AppBarWithTitle(title: 'Change Your Password'),
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(FocusNode());
        },
        child: SingleChildScrollView(
          padding: EdgeInsets.only(left: 15, right: 15, top: 20, bottom: 80),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (!isSocial) ...[
                      Text(
                        'Current Password',
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      const SizedBox(height: 12),
                      Input(
                        obscureText: _opword,
                        keyboardType: TextInputType.visiblePassword,
                        textInputAction: TextInputAction.done,
                        suffixIcon: IconButton(
                          icon: Icon(
                            _opword ? Icons.visibility : Icons.visibility_off,
                            size: 14,
                          ),
                          onPressed: () {
                            setState(() {
                              _opword = !_opword;
                            });
                          },
                        ),
                        hintText: 'Enter Current Password',
                        validator: (value) {
                          if (value == null ||
                              value.isEmpty ||
                              value.trim().length <= 1) {
                            return 'Required';
                          }
                          return null;
                        },
                        onSaved: (value) {
                          _opassword = value!;
                        },
                      ),
                      const SizedBox(height: 20),
                    ],
                    Text(
                      'New Password',
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    const SizedBox(height: 12),
                    Input(
                      obscureText: _pword,
                      keyboardType: TextInputType.visiblePassword,
                      textInputAction: TextInputAction.done,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _pword ? Icons.visibility : Icons.visibility_off,
                          size: 14,
                        ),
                        onPressed: () {
                          setState(() {
                            _pword = !_pword;
                          });
                        },
                      ),
                      hintText: 'Enter New Password',
                      onChanged: (value) {
                        setState(() => _password = value);
                        _testPassword(value);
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
                    const SizedBox(height: 5),
                    if (_password != '') ...[
                      SizedBox(
                        height: 20,
                        child: LayoutBuilder(builder: (context, constraints) {
                          return Stack(
                            children: [
                              Align(
                                alignment: Alignment.center,
                                child: Container(
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color: Color(0xFFF5F5F5),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                              ),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: FractionallySizedBox(
                                  widthFactor:
                                      _match.reduce((a, b) => a + b) / 5,
                                  child: Container(
                                    height: 8,
                                    decoration: BoxDecoration(
                                      color: _match.reduce((a, b) => a + b) == 5
                                          ? Color(0xFF34C759)
                                          : Color(0xFFFF8C00),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                  ),
                                ),
                              ),
                              Row(
                                children: [
                                  SizedBox(
                                      width: (constraints.maxWidth * 0.5) - 10),
                                ],
                              )
                            ],
                          );
                        }),
                      ),
                      const SizedBox(height: 5),
                    ],
                    Text(
                      'Your password must include:',
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            color: Color(0xFF7D827D),
                          ),
                    ),
                    const SizedBox(height: 5),
                    PasswordTest(match: _match),
                    const SizedBox(height: 20),
                    Text(
                      'Confirm Password',
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    const SizedBox(height: 12),
                    Input(
                      obscureText: _rpword,
                      keyboardType: TextInputType.visiblePassword,
                      textInputAction: TextInputAction.done,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _rpword ? Icons.visibility : Icons.visibility_off,
                          size: 14,
                        ),
                        onPressed: () {
                          setState(() {
                            _rpword = !_rpword;
                          });
                        },
                      ),
                      hintText: 'Re-Enter New Password',
                      validator: (value) {
                        if (value == null ||
                            value.isEmpty ||
                            value.trim().length <= 1) {
                          return 'Required';
                        }

                        if (value != _password) {
                          return "Password don't match";
                        }

                        return null;
                      },
                      // onSaved: (value) {
                      //   _rpassword = value!;
                      // },
                    ),
                  ],
                ),
                const SizedBox(height: 160),
                Button(
                  text: isSocial ? "Create Password" : 'Change Password',
                  loading: _isLoading,
                  onPressed: () => _changePassword(isSocial),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
