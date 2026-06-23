import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';

class AccountLockedScreen extends StatefulWidget {
  const AccountLockedScreen({super.key});
  static const route = '/auth/account-locked';

  @override
  State<AccountLockedScreen> createState() => _AccountLockedScreenState();
}

class _AccountLockedScreenState extends State<AccountLockedScreen> {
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
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 60),
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
            spacing: 50,
            children: [
              Column(
                children: [
                  // SizedBox(height: 100),
                  Image.asset(
                    'assets/images/account-locked.png',
                    width: 154,
                    height: 154,
                  ),
                  SizedBox(height: 30),
                  SizedBox(
                    width: 300,
                    child: Text(
                      'Account Temporarily Locked',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  SizedBox(height: 10),
                  SizedBox(
                    width: 359,
                    child: Text.rich(
                      style: Theme.of(context).textTheme.bodyLarge,
                      textAlign: TextAlign.center,
                      TextSpan(
                        text:
                            'Your account has been temporarily locked due to ',
                        children: [
                          TextSpan(
                            text: 'three incorrect login attempts',
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.secondary,
                            ),
                          ),
                          TextSpan(
                            text:
                                '. This is a security measure to protect your account',
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Button(
                text: 'Try again in 30 minutes',
                icon: Icon(
                  Iconsax.timer_start_copy,
                  size: 24,
                  color: Colors.white,
                ),
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
