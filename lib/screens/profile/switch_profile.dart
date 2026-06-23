import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:thelivry_mobile_app/generated/auth/mutations.gql.dart';
import 'package:thelivry_mobile_app/generated/kyc/queries.gql.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/generated/auth/queries.gql.dart';
import 'package:thelivry_mobile_app/graphql/client.dart';
import 'package:thelivry_mobile_app/layout/home.dart';
import 'package:thelivry_mobile_app/layout/partner.dart';
import 'package:thelivry_mobile_app/providers/home.dart';
import 'package:thelivry_mobile_app/providers/partner_mode.dart';
import 'package:thelivry_mobile_app/utils/gql_client.dart';
import 'package:thelivry_mobile_app/widgets/appbar/appbar_wt.dart';

class SwitchProfileScreen extends ConsumerStatefulWidget {
  const SwitchProfileScreen({super.key});
  static const route = '/switch-profile';

  @override
  ConsumerState<SwitchProfileScreen> createState() =>
      _SwitchProfileScreenState();
}

class _SwitchProfileScreenState extends ConsumerState<SwitchProfileScreen> {
  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(userProvider);
    final partnerMode =
        ref.watch(partnerModeProvider); // single source of truth

    return Scaffold(
      appBar: AppBarWithTitle(title: 'Switch Profile'),
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(FocusNode());
        },
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 30),
          child: Column(
            spacing: 30,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: SizedBox(
                  width: 324,
                  child: Text(
                    'Choose your preferred role on this app. Your experience and available features will be based on your selected profile.',
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          color: Color(0xFF5A5E5A),
                        ),
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: Color(0xFFF5F5F5), width: 1.5),
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${partnerMode ? 'User' : 'Delivery Partner'} Mode',
                      style: Theme.of(context)
                          .textTheme
                          .bodyLarge!
                          .copyWith(fontWeight: FontWeight.w500),
                    ),
                    GestureDetector(
                      onTap: () async {
                        // determine target mode
                        final nextMode = !partnerMode;

                        if (nextMode) {
                          // switching to partner: optional KYC gate as before
                          setState(() => _loading = true);
                          final res = await client.query$GetAllUserKyc();
                          if (res.hasException) {
                            setState(() => _loading = false);
                            // abort on error, keep mode unchanged
                            return;
                          }

                          final prefs = await SharedPreferences.getInstance();
                          final refresh = prefs.getString('refresh') ?? '';

                          final res2 = await clientRefresh(refresh)
                              .mutate$RefreshTokens();
                          setState(() => _loading = false);

                          if (!res2.hasException) {
                            final tokens = res2.parsedData?.refreshTokens;
                            if (tokens != null) {
                              await prefs.setString(
                                'token',
                                tokens.accessToken,
                              );
                              await prefs.setString(
                                'refresh',
                                tokens.refreshToken,
                              );
                            }
                          }

                          // ensure role present locally
                          if (user != null &&
                              !user.roles.contains(Enum$UserRoles.Partner)) {
                            final updated = user.copyWith(
                              roles: [...user.roles, Enum$UserRoles.Partner],
                            );
                            ref.read(userProvider.notifier).set(updated);
                          }
                        }

                        // update provider state (persists inside provider)
                        await ref
                            .read(partnerModeProvider.notifier)
                            .setPartnerMode(nextMode);

                        // reset tab and navigate to the selected profile layout
                        ref.read(selectedIndexProvider.notifier).set(0);

                        if (!mounted) return;
                        Navigator.of(context).pushNamedAndRemoveUntil(
                          nextMode ? PartnerHomeLayout.route : HomeLayout.route,
                          (Route<dynamic> route) => false,
                        );
                      },
                      child: _loading
                          ? SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : AnimatedContainer(
                              duration: Duration(milliseconds: 200),
                              padding: EdgeInsets.symmetric(horizontal: 4),
                              height: 33,
                              width: 54,
                              decoration: BoxDecoration(
                                color: partnerMode
                                    ? Color(0xFF4CAF50)
                                    : Color(0xFFCBCDCB),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(20)),
                              ),
                              child: Row(
                                mainAxisAlignment: partnerMode
                                    ? MainAxisAlignment.end
                                    : MainAxisAlignment.start,
                                children: [
                                  Container(
                                    height: 25,
                                    width: 25,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(25)),
                                    ),
                                  )
                                ],
                              ),
                            ),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
