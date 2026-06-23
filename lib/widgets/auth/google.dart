import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:thelivry_mobile_app/generated/auth/mutations.gql.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/graphql/client.dart';
import 'package:thelivry_mobile_app/layout/home.dart';
import 'package:thelivry_mobile_app/layout/partner.dart';
import 'package:thelivry_mobile_app/widgets/toast/toast.dart';

class GoogleAuth extends StatefulWidget {
  const GoogleAuth({super.key});

  @override
  State<GoogleAuth> createState() => _GoogleAuthState();
}

class _GoogleAuthState extends State<GoogleAuth> {
  bool _loading = false;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;
  bool _initialized = false;

  Future<void> _ensureInitialized() async {
    if (_initialized) return;
    await _googleSignIn.initialize(
      clientId: Platform.isIOS
          ? '855464493451-rn4lui5ldk52u9r7i2uab9siak60bpkj.apps.googleusercontent.com'
          : null,
      serverClientId: Platform.isIOS
          ? null
          : '855464493451-906r58jdikjt147ov0bvvfk2m75uua1n.apps.googleusercontent.com',
    );
    _initialized = true;
  }

  void _signInWithGoogle() async {
    try {
      setState(() => _loading = true);
      await _ensureInitialized();

      GoogleSignInAccount? googleUser;
      if (_googleSignIn.supportsAuthenticate()) {
        googleUser = await _googleSignIn
            .authenticate(scopeHint: const ['email', 'profile', 'openid']);
      } else {
        // Best-effort lightweight auth on platforms that don't support authenticate.
        googleUser = await _googleSignIn.attemptLightweightAuthentication();
      }

      if (googleUser == null) {
        setState(() => _loading = false);
        // throw Exception("User cancelled sign-in");
        return;
      }

      final googleAuth = googleUser.authentication;
      final idToken = googleAuth.idToken;

      if (idToken == null) {
        throw Exception("Missing ID Token");
      }
      final res = await client.mutate$GoogleAuth(
        Options$Mutation$GoogleAuth(
          variables: Variables$Mutation$GoogleAuth(
            googleAuthInput: Input$GoogleAuthInput(
              idToken: idToken,
              type: Platform.operatingSystem == "android"
                  ? Enum$GoogleAuthType.android
                  : Enum$GoogleAuthType.ios,
            ),
          ),
        ),
      );
      setState(() => _loading = false);

      if (!res.hasException) {
        final prefs = await SharedPreferences.getInstance();
        prefs.setString('token', res.parsedData?.googleAuth.accessToken ?? '');
        prefs.setString(
            'refresh', res.parsedData?.googleAuth.refreshToken ?? '');
        prefs.setBool('signedUp', true);
        final partner = prefs.getBool('partnerMode') ?? false;
        if (mounted) {
          Navigator.of(context).pushNamedAndRemoveUntil(
            partner &&
                    res.parsedData!.googleAuth.roles
                        .contains(Enum$UserRoles.Partner)
                ? PartnerHomeLayout.route
                : HomeLayout.route,
            (Route<dynamic> route) => false,
          );
        }
      }
    } on GoogleSignInException catch (e) {
      // Swallow user-cancel without showing a toast.
      setState(() => _loading = false);
      if (e.code == GoogleSignInExceptionCode.canceled) {
        return;
      }

      if (mounted) {
        ToastService().show(
          context: context,
          message: "Google Sign-In error: ${e.description}",
          type: ToastType.error,
          duration: Duration(seconds: 5),
        );
      }
    }

    // catch (e) {
    // setState(() => _loading = false);
    //   if (mounted) {
    //     ToastService().show(
    //       context: context,
    //       message: "Google Sign-In error: $e",
    //       type: ToastType.error,
    //       duration: Duration(seconds: 5),
    //     );
    //   }
    // }
  }

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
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
      onPressed: _loading ? null : () => _signInWithGoogle(),
      icon: _loading
          ? SizedBox(
              height: 16,
              width: 16,
              child: CircularProgressIndicator(
                color: Colors.black,
                strokeWidth: 2,
              ),
            )
          : null,
      label: Row(
        spacing: 10,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            'assets/images/google.svg',
            width: 20,
            height: 20,
          ),
          Text(
            'Continue with google',
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  color: const Color(0xFF5A5E5A),
                ),
          )
        ],
      ),
    );
  }
}
