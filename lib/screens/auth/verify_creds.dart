import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thelivry_mobile_app/generated/auth/mutations.gql.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/graphql/client.dart';
import 'package:thelivry_mobile_app/providers/auth.dart';
import 'package:thelivry_mobile_app/screens/auth/signup.dart';
import 'package:thelivry_mobile_app/screens/auth/signup_success.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/input/input.dart';
import 'package:thelivry_mobile_app/widgets/input/pin.dart';

class VerifyCredentialsScreen extends ConsumerStatefulWidget {
  const VerifyCredentialsScreen({super.key});
  static const route = '/auth/verify-creds';

  @override
  ConsumerState<VerifyCredentialsScreen> createState() =>
      _VerifyCredentialsScreenState();
}

class _VerifyCredentialsScreenState
    extends ConsumerState<VerifyCredentialsScreen> {
  final _formKey = GlobalKey<FormState>();

  String _otp = '';
  bool _isLoading = false;
  bool _codeSent = false;
  bool disableVerify = false;

  void _sendCode(String type) async {
    setState(() {
      _isLoading = true;
      _codeSent = false;
    });

    final res = await client.mutate$SendOtp(
      Options$Mutation$SendOtp(
        variables: Variables$Mutation$SendOtp(
          sendOtpInput: Input$SendOtpInput(
            input: type == 'Email'
                ? ref.read(authProvider).email ?? ''
                : ref.read(authProvider).phone ?? '',
            type: type == 'Email'
                ? Enum$VerificationType.email
                : Enum$VerificationType.phone,
          ),
        ),
      ),
    );
    setState(() => _isLoading = false);
    if (!res.hasException) {
      setState(() => _codeSent = true);
    }
  }

  void _verifyCredentials(String type, String otp) async {
    setState(() => _isLoading = true);

    final res = await client.mutate$VerifyOtp(
      Options$Mutation$VerifyOtp(
        variables: Variables$Mutation$VerifyOtp(
          verifyOtpInput: Input$VerifyOtpInput(
            input: type == 'Email'
                ? ref.read(authProvider).email ?? ''
                : ref.read(authProvider).phone ?? '',
            type: type == 'Email'
                ? Enum$VerificationType.email
                : Enum$VerificationType.phone,
            otp: otp,
          ),
        ),
      ),
    );
    setState(() => _isLoading = false);
    if (!res.hasException) {
      if (mounted) {
        Navigator.of(context).pushNamed(
          SignupSuccessScreen.route,
          arguments: {'type': type},
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map;
    final isEmail = args['type'] == 'Email';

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
            vertical: 60,
          ),
          child: Column(
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 200,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 4,
                      children: [
                        Container(
                          height: 4,
                          width: 64,
                          color: Color(0xFFFF8C00),
                        ),
                        Container(
                          height: 4,
                          width: 64,
                          color:
                              isEmail ? Color(0xFFFABA6B) : Color(0xFFFF8C00),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    SizedBox(
                      width: double.infinity,
                      child: Text(
                        '${args['type']} Verification',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    const SizedBox(height: 40),
                    Text(
                      textAlign: TextAlign.left,
                      'We sent a verification code to :',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Input(
                          initialValue: isEmail
                              ? ref.read(authProvider).email
                              : ref.read(authProvider).phone,
                          readOnly: true,
                          prefixIcon: Icon(
                            isEmail ? Icons.mail : Icons.call,
                            size: 14,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Form(
                          key: _formKey,
                          child: PinInput(
                            onCompleted: (val) {
                              setState(() => _otp = val);
                              _verifyCredentials(args['type'], val);
                            },
                            onChange: (val) {
                              setState(() {
                                if (val.isNotEmpty && val.length == 6) {
                                  disableVerify = true;
                                } else {
                                  disableVerify = false;
                                }
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Column(
                  spacing: 10,
                  children: [
                    if (_codeSent) ...[
                      Button(
                        disabled: !disableVerify,
                        text: 'Verify code',
                        loading: _isLoading,
                        onPressed: () => _verifyCredentials(args['type'], _otp),
                      ),
                      Button(
                        text: 'Resend code',
                        type: Type.outline,
                        variant: Variant.orange,
                        onPressed: () => _sendCode(args['type']),
                        loading: _isLoading,
                      ),
                    ] else ...[
                      Button(
                        text: 'Send code',
                        onPressed: () => _sendCode(args['type']),
                        loading: _isLoading,
                      ),
                    ],
                    Text.rich(
                      style: Theme.of(context).textTheme.bodyLarge,
                      TextSpan(
                        text: 'Change ${args['type']}',
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.of(context).pushNamed(
                              SignUpScreen.route,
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
