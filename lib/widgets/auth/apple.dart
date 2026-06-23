import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppleAuth extends StatefulWidget {
  const AppleAuth({super.key});

  @override
  State<AppleAuth> createState() => _AppleAuthState();
}

class _AppleAuthState extends State<AppleAuth> {
  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(double.infinity, 54),
        side: const BorderSide(
          width: 1,
          color: Color(0xFFE5E6E5),
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(12),
          ),
        ),
      ),
      onPressed: () {},
      child: Row(
        spacing: 10,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            'assets/images/apple.svg',
            width: 20,
            height: 20,
          ),
          Text(
            'Continue with apple',
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  color: const Color(0xFF5A5E5A),
                ),
          )
        ],
      ),
    );
  }
}
