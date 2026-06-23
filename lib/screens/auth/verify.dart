import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thelivry_mobile_app/providers/auth.dart';
import 'package:thelivry_mobile_app/screens/auth/verify_creds.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/input/input.dart';

class VerifyScreen extends ConsumerStatefulWidget {
  const VerifyScreen({super.key});
  static const route = '/auth/verify';

  @override
  ConsumerState<VerifyScreen> createState() => _VerifyScreenState();
}

class _VerifyScreenState extends ConsumerState<VerifyScreen> {
  void _verify() {
    Navigator.of(context)
        .pushNamed(VerifyCredentialsScreen.route, arguments: {'type': 'Email'});
  }

  @override
  Widget build(BuildContext context) {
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
            vertical: 80,
          ),
          child: Column(spacing: 200, children: [
            Column(
              children: [
                Text(
                  'Account Verify',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: 344,
                  child: Text.rich(
                    style: Theme.of(context).textTheme.bodyLarge,
                    textAlign: TextAlign.center,
                    TextSpan(
                        text:
                            'For your security and to access all our services, please verify your ',
                        children: [
                          TextSpan(
                            text: 'email and phone',
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.secondary,
                            ),
                          ),
                          TextSpan(text: ' information by clicking on them'),
                        ]),
                  ),
                ),
                const SizedBox(height: 40),
                Input(
                  initialValue: ref.read(authProvider).email,
                  readOnly: true,
                  prefixIcon: Icon(
                    Icons.mail,
                    size: 14,
                  ),
                  suffixIcon: Transform.scale(
                    scale: .8,
                    child: Checkbox(
                      activeColor: Theme.of(context).colorScheme.secondary,
                      side: BorderSide(
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      value: true,
                      onChanged: (bool? value) {},
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Input(
                  initialValue: ref.read(authProvider).phone,
                  readOnly: true,
                  prefixIcon: Icon(
                    Icons.call,
                    size: 14,
                  ),
                  suffixIcon: Transform.scale(
                    scale: .8,
                    child: Checkbox(
                      activeColor: Theme.of(context).colorScheme.secondary,
                      side: BorderSide(
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      value: ref.watch(authProvider).isPhoneVerify,
                      onChanged: (bool? value) {
                        ref.read(authProvider.notifier).set(
                              isPhoneVerify: value,
                            );
                      },
                    ),
                  ),
                ),
              ],
            ),
            Button(
              text: 'Continue to your account',
              onPressed: _verify,
            )
          ]),
        ),
      ),
    );
  }
}
