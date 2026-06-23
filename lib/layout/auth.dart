import 'package:flutter/material.dart';

class AuthLayout extends StatelessWidget {
  const AuthLayout({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Image.asset(
          //   'assets/images/auth-bg.png',
          //   width: MediaQuery.sizeOf(context).width,
          //   fit: BoxFit.cover,
          // ),
          SizedBox(
            width: MediaQuery.sizeOf(context).width,
            height: MediaQuery.sizeOf(context).height,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 700,
                  padding: const EdgeInsets.only(
                    left: 50,
                    right: 50,
                    top: 40,
                    bottom: 60,
                  ),
                  // height: 800,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.all(
                      Radius.circular(15),
                    ),
                  ),
                  child: Column(
                    children: [
                      // Image.asset(
                      //   'assets/images/logo.png',
                      //   width: 200,
                      //   height: 80,
                      // ),
                      const SizedBox(height: 32),
                      child
                    ],
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
