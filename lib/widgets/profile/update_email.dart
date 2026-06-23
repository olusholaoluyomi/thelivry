import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thelivry_mobile_app/generated/auth/mutations.gql.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/generated/auth/queries.gql.dart';
import 'package:thelivry_mobile_app/graphql/client.dart';
import 'package:thelivry_mobile_app/providers/home.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/input/input.dart';
import 'package:thelivry_mobile_app/widgets/input/pin.dart';
import 'package:thelivry_mobile_app/widgets/toast/toast.dart';

class UpdateEmail extends ConsumerStatefulWidget {
  const UpdateEmail({super.key, this.user});

  final Query$GetMe$getMe? user;

  @override
  ConsumerState<UpdateEmail> createState() => _UpdateEmailState();
}

class _UpdateEmailState extends ConsumerState<UpdateEmail> {
  // final _formKey = GlobalKey<FormState>();
  String _email = '';
  String _otp = '';
  bool _isLoading = false;
  bool _isEmailSent = false;

  void _updateEmail() async {
    if (_email.trim() == '') return;

    setState(() => _isLoading = true);
    final res = await client.mutate$UpdateMe(
      Options$Mutation$UpdateMe(
        variables: Variables$Mutation$UpdateMe(
          updateUserInput: Input$UpdateUserInput(email: _email),
        ),
      ),
    );
    setState(() => _isLoading = false);
    if (!res.hasException) {
      if (mounted) {
        setState(() => _isEmailSent = true);
        if (mounted) {
          ToastService().show(
            context: context,
            message: 'Code has been sent to your email',
            type: ToastType.success,
          );
        }

        final userJS = widget.user!.copyWith(
          email: _email,
          isEmailVerified: false,
        );
        ref.read(userProvider.notifier).set(userJS);
      }
    }

    //  else {
    //   if (mounted) {
    //     ToastService().show(
    //       context: context,
    //       message: res.error ?? '',
    //       type: ToastType.error,
    //     );
    //   }
    // }
  }

  void _sendCode() async {
    if (_email.trim() == '') return;

    setState(() => _isLoading = true);
    final res = await client.mutate$SendOtp(
      Options$Mutation$SendOtp(
        variables: Variables$Mutation$SendOtp(
          sendOtpInput: Input$SendOtpInput(
            input: _email,
            type: Enum$VerificationType.email,
          ),
        ),
      ),
    );
    setState(() => _isLoading = false);
    if (!res.hasException) {
      setState(() => _isEmailSent = true);
      if (mounted) {
        ToastService().show(
          context: context,
          message: 'Code has been sent to your email',
          type: ToastType.success,
        );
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

  void _verifyCredentials() async {
    if (_otp.trim() == '' || _email.trim() == '') return;
    setState(() => _isLoading = true);

    final res = await client.mutate$VerifyOtp(
      Options$Mutation$VerifyOtp(
        variables: Variables$Mutation$VerifyOtp(
          verifyOtpInput: Input$VerifyOtpInput(
            input: _email,
            type: Enum$VerificationType.email,
            otp: _otp,
          ),
        ),
      ),
    );
    setState(() => _isLoading = false);
    if (!res.hasException) {
      if (mounted) {
        Navigator.pop(context);
        ToastService().show(
          context: context,
          message: 'Email address has been updated',
          type: ToastType.success,
        );

        final userJS = widget.user!.copyWith(
          email: _email,
          isEmailVerified: true,
        );
        ref.read(userProvider.notifier).set(userJS);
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

  @override
  Widget build(BuildContext context) {
    return _isEmailSent
        ? Container(
            height: 350,
            padding: EdgeInsets.symmetric(
              horizontal: 16,
            ),
            child: Column(
              spacing: 10,
              children: [
                Column(
                  spacing: 12,
                  children: [
                    Text(
                      "Verify email",
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    Text.rich(
                      textAlign: TextAlign.center,
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall!
                          .copyWith(color: Color(0xFF7D827D)),
                      TextSpan(
                        text: 'We sent a verification code to ',
                        children: [
                          TextSpan(
                            text: _email,
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                _sendCode();
                              },
                            style: TextStyle(fontWeight: FontWeight.w500),
                          ),
                          TextSpan(text: ', please enter the code below'),
                        ],
                      ),
                    )
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 2,
                  children: [
                    PinInput(
                      onCompleted: (val) {
                        setState(() => _otp = val);
                        _verifyCredentials();
                      },
                      onChange: (val) {},
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Button(
                  text: "Verify Email",
                  onPressed: _verifyCredentials,
                  loading: _isLoading,
                  disabled: _isLoading,
                ),
                Button(
                  text: 'change email',
                  type: Type.outline,
                  side: BorderSide(width: 0, color: Color(0x00000000)),
                  onPressed: () {
                    setState(() {
                      _isEmailSent = false;
                      _otp = '';
                      _email = '';
                    });
                  },
                ),
                Text.rich(
                  style: Theme.of(context).textTheme.bodySmall,
                  TextSpan(
                    text: 'Didn’t receive code? ',
                    children: [
                      TextSpan(
                        text: 'Resend',
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            _sendCode();
                          },
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.secondary,
                          decorationColor:
                              Theme.of(context).colorScheme.secondary,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          )
        : Container(
            height: 288,
            padding: EdgeInsets.symmetric(
              horizontal: 16,
            ),
            child: Column(
              spacing: 10,
              children: [
                Column(
                  spacing: 12,
                  children: [
                    Text(
                      "Update email address",
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    Text(
                      "Enter new email below; this will require verification, do you want to proceed?",
                      textAlign: TextAlign.center,
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall!
                          .copyWith(color: Color(0xFF7D827D)),
                    )
                  ],
                ),
                const SizedBox(height: 5),
                Input(
                  prefixIcon: Icon(
                    Icons.mail,
                    size: 20,
                  ),
                  hintText: widget.user!.email,
                  // labelText: 'Enter First Name',
                  onChanged: (val) => setState(() {
                    _email = val;
                  }),
                ),
                const SizedBox(height: 5),
                Button(
                  text: "Yes, Send Verification Code",
                  onPressed: _updateEmail,
                  loading: _isLoading,
                  disabled: _isLoading,
                )
              ],
            ),
          );
  }
}
