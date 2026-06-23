import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/screens/auth/signup.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';

class GettingStarted extends StatelessWidget {
  const GettingStarted({super.key});
  static const route = '/getting-started';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(FocusNode());
        },
        child: Stack(
          children: [
            Image.asset(
              'assets/images/getting-started.png',
              width: MediaQuery.sizeOf(context).width,
              height: MediaQuery.sizeOf(context).height - 200,
              fit: BoxFit.cover,
            ),
            Container(
              padding: const EdgeInsets.only(top: 64),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/icons/icon-64.png',
                    width: 40,
                    height: 40,
                  ),
                ],
              ),
            ),
            SizedBox(
              width: MediaQuery.sizeOf(context).width,
              height: MediaQuery.sizeOf(context).height,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    // width: 700,
                    padding: const EdgeInsets.only(
                      left: 15,
                      right: 15,
                      top: 40,
                      bottom: 60,
                    ),
                    // height: 360,
                    decoration: const BoxDecoration(
                      color: Color(0xFF005200),
                      // borderRadius: BorderRadius.all(
                      //   Radius.circular(15),
                      // ),
                    ),
                    child: Column(
                      children: [
                        SizedBox(
                          width: 253,
                          child: Text(
                            'Welcome to TheLivry',
                            textAlign: TextAlign.center,
                            style: Theme.of(
                              context,
                            ).textTheme.titleLarge!.copyWith(
                                  color: Colors.white,
                                  height: 48 / 40,
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                        ),
                        const SizedBox(height: 30),
                        SizedBox(
                          width: 253,
                          child: Text(
                            'Join us to start delivering together, smarter and faster',
                            textAlign: TextAlign.center,
                            style: Theme.of(
                              context,
                            ).textTheme.bodyLarge!.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                        ),
                        const SizedBox(height: 40),
                        Button(
                          text: 'Get Started',
                          variant: Variant.white,
                          onPressed: () {
                            Navigator.of(context)
                                .pushReplacementNamed(SignUpScreen.route);
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
