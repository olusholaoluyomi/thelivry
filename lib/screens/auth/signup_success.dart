import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:thelivry_mobile_app/providers/auth.dart';
import 'package:thelivry_mobile_app/screens/auth/login.dart';
import 'package:thelivry_mobile_app/screens/auth/verify_creds.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';

class SignupSuccessScreen extends ConsumerStatefulWidget {
  const SignupSuccessScreen({super.key});
  static const route = '/auth/signup-success';

  @override
  ConsumerState<SignupSuccessScreen> createState() =>
      _SignupSuccessScreenState();
}

class _SignupSuccessScreenState extends ConsumerState<SignupSuccessScreen> {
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
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 60),
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
            spacing: 200,
            children: [
              Column(
                children: [
                  // SizedBox(height: 100),
                  Image.asset(
                    'assets/images/${isEmail ? 'email' : 'phone'}-success.png',
                    width: 154,
                    height: 154,
                  ),
                  SizedBox(height: 30),
                  SizedBox(
                    width: 300,
                    child: Text(
                      '${args['type']} Verification Successful',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    width: 300,
                    child: Text.rich(
                      style: Theme.of(context).textTheme.bodyLarge,
                      textAlign: TextAlign.center,
                      TextSpan(
                          text:
                              'Your ${args['type']} is verified.${!isEmail || (isEmail && !ref.read(authProvider).isPhoneVerify) ? " you can start using the" : " press next to verify your phone number"} ',
                          children: [
                            if (!isEmail ||
                                (isEmail &&
                                    !ref.read(authProvider).isPhoneVerify)) ...[
                              TextSpan(
                                text: 'Thelivry',
                                style: TextStyle(
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                              ),
                              TextSpan(text: ' application'),
                            ],
                          ]),
                    ),
                  ),
                ],
              ),
              Button(
                text: ref.read(authProvider).isPhoneVerify && isEmail
                    ? 'Next'
                    : 'Login',
                onPressed: () async {
                  if (ref.read(authProvider).isPhoneVerify && isEmail) {
                    Navigator.of(context).pushNamed(
                        VerifyCredentialsScreen.route,
                        arguments: {'type': 'Phone Number'});
                  } else {
                    Navigator.of(context).pushNamed(
                      LoginScreen.route,
                    );
                    final prefs = await SharedPreferences.getInstance();
                    prefs.setBool('signedUp', true);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
