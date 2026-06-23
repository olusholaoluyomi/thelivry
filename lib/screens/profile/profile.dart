import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:thelivry_mobile_app/generated/auth/mutations.gql.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/graphql/auth/index.dart';
import 'package:thelivry_mobile_app/graphql/client.dart';
import 'package:thelivry_mobile_app/providers/home.dart';
import 'package:thelivry_mobile_app/screens/auth/login.dart';
import 'package:thelivry_mobile_app/screens/profile/change_password.dart';
import 'package:thelivry_mobile_app/screens/profile/faq.dart';
import 'package:thelivry_mobile_app/screens/profile/personal_info.dart';
import 'package:thelivry_mobile_app/screens/profile/profile_list.dart';
import 'package:thelivry_mobile_app/screens/profile/support.dart';
import 'package:thelivry_mobile_app/screens/profile/switch_profile.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});
  static const route = '/profile';

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final user = ref.watch(userProvider);
    final isSocial = user != null &&
        user.accountTypes.length == 1 &&
        user.accountTypes[0] == Enum$AccountType.GOOGLE;

    final List<MenuSection> lists = [
      MenuSection(
        heading: 'ACCOUNT',
        children: [
          MenuItem(
            icon: Icon(
              Iconsax.user_copy,
              size: 22,
              color: Color(0xFF7D827D),
            ),
            onTap: () {
              Navigator.of(context).pushNamed(PersonalInfoScreen.route);
            },
            text: 'Personal Info',
          ),
          MenuItem(
            icon: HugeIcon(
              icon: HugeIcons.strokeRoundedArrowDataTransferHorizontal,
              size: 22,
              color: Color(0xFF7D827D),
            ),
            onTap: () {
              Navigator.of(context).pushNamed(SwitchProfileScreen.route);
            },
            text: 'Switch Profile',
          )
        ],
      ),
      MenuSection(
        heading: 'SECURITY',
        children: [
          MenuItem(
            icon: Icon(
              Iconsax.lock_copy,
              size: 22,
              color: Color(0xFF7D827D),
            ),
            onTap: () {
              Navigator.of(context).pushNamed(ChangePasswordScreen.route);
            },
            text: isSocial ? 'Create Password' : 'Change Password',
          )
        ],
      ),
      MenuSection(
        heading: 'OTHER',
        children: [
          MenuItem(
            icon: Icon(
              Iconsax.support_copy,
              size: 22,
              color: Color(0xFF7D827D),
            ),
            onTap: () {
              Navigator.of(context).pushNamed(SupportScreen.route);
            },
            text: 'Support',
          ),
          MenuItem(
            icon: Icon(
              Icons.contact_support_outlined,
              size: 22,
              color: Color(0xFF7D827D),
            ),
            onTap: () {
              Navigator.of(context).pushNamed(FAQScreen.route);
            },
            text: 'FAQs',
          ),
          MenuItem(
            icon: Icon(
              Icons.info_outline,
              size: 22,
              color: Color(0xFF7D827D),
            ),
            onTap: () {},
            text: 'Terms of Service',
          ),
        ],
      ),
      MenuSection(
        children: [
          MenuItem(
            icon: Icon(
              Iconsax.logout_copy,
              size: 22,
              color: Color(0xFF7D827D),
            ),
            onTap: () {
              showModalBottomSheet(
                  showDragHandle: true,
                  useSafeArea: true,
                  backgroundColor: Colors.white,
                  context: context,
                  builder: (BuildContext context) {
                    return Container(
                      height: 226,
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                      ),
                      child: Column(
                        spacing: 12,
                        children: [
                          Column(
                            spacing: 12,
                            children: [
                              Text(
                                "Logout of your account?",
                                style: Theme.of(context).textTheme.titleSmall,
                              ),
                              Text(
                                "You will have to sign in again with your credentials to continue on this device",
                                textAlign: TextAlign.center,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall!
                                    .copyWith(color: Color(0xFF7D827D)),
                              ),
                            ],
                          ),
                          Button(
                            text: "Logout",
                            type: Type.outline,
                            variant: Variant.red,
                            onPressed: () {
                              onUserSignOut();
                              Navigator.of(context).pushNamedAndRemoveUntil(
                                LoginScreen.route,
                                (Route<dynamic> route) => false,
                              );
                              ref.read(selectedIndexProvider.notifier).set(0);
                            },
                          )
                        ],
                      ),
                    );
                  });
            },
            text: 'Logout',
            rightArrow: false,
          ),
          MenuItem(
            icon: Icon(
              Iconsax.trash_copy,
              size: 22,
              color: Color(0xFFFF3B30),
            ),
            onTap: () {
              showModalBottomSheet(
                  showDragHandle: true,
                  useSafeArea: true,
                  backgroundColor: Colors.white,
                  context: context,
                  builder: (BuildContext context) {
                    bool loading = false;
                    return StatefulBuilder(
                      builder:
                          (BuildContext context, StateSetter setModalState) {
                        return Container(
                          height: 430,
                          padding: EdgeInsets.symmetric(
                            horizontal: 16,
                          ),
                          child: Column(
                            spacing: 24,
                            children: [
                              Image.asset(
                                'assets/images/del-img.png',
                                width: 112,
                                height: 112,
                              ),
                              Column(
                                spacing: 12,
                                children: [
                                  Text(
                                    "Delete your account?",
                                    style:
                                        Theme.of(context).textTheme.titleSmall,
                                  ),
                                  Text(
                                    "We’re sorry to see you go. Deleting your account means losing your history, preferences, and access. Are you sure?",
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall!
                                        .copyWith(color: Color(0xFF7D827D)),
                                  ),
                                ],
                              ),
                              Column(
                                spacing: 8,
                                children: [
                                  Button(
                                    text: "Yes, Delete my Account",
                                    type: Type.outline,
                                    variant: Variant.red,
                                    loading: loading,
                                    onPressed: () async {
                                      setModalState(() => loading = true);
                                      final res =
                                          await client.mutate$DeleteAccount();
                                      if (!context.mounted) return;
                                      setModalState(() => loading = false);
                                      if (!res.hasException) {
                                        onUserSignOut();
                                        Navigator.of(context)
                                            .pushNamedAndRemoveUntil(
                                          LoginScreen.route,
                                          (Route<dynamic> route) => false,
                                        );
                                      }
                                    },
                                  ),
                                  Button(
                                    text: "Cancel!",
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                  )
                                ],
                              )
                            ],
                          ),
                        );
                      },
                    );
                  });
            },
            text: 'Delete Account',
            rightArrow: false,
            color: Color(0xFFFF3B30),
          ),
        ],
        hasBottom: false,
      ),
    ];

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).requestFocus(FocusNode());
      },
      child: SingleChildScrollView(
        padding: EdgeInsets.only(bottom: 40),
        child: SizedBox(
          width: double.infinity,
          child: Column(
            children: <Widget>[
              Column(
                spacing: 12,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Color(0xFFF5F5F5),
                    child: Text(
                      user == null
                          ? ''
                          : '${user.firstName.split('')[0]}${user.lastName.split('')[0]}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                  Column(
                    children: [
                      Text(
                        user == null
                            ? ''
                            : '${user.firstName} ${user.lastName}',
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                      ),
                      Text(
                        user == null ? '' : user.email,
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                              color: Color(0xFF7D827D),
                            ),
                      ),
                    ],
                  ),
                ],
              ),
              Column(
                spacing: 12,
                children: lists.map((el) {
                  return Column(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 12,
                          children: [
                            if (el.heading != null)
                              Text(
                                el.heading!,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium!
                                    .copyWith(
                                      color: Color(0xFFA7AAA7),
                                    ),
                              ),
                            ...el.children.map((item) {
                              return GestureDetector(
                                onTap: item.onTap,
                                child: SizedBox(
                                  height: 44,
                                  width: double.infinity,
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        spacing: 12,
                                        children: [
                                          item.icon,
                                          Text(
                                            item.text,
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyMedium!
                                                .copyWith(
                                                  color: item.color ??
                                                      Color(0xFF1A1A1A),
                                                ),
                                          ),
                                        ],
                                      ),
                                      if (item.rightArrow)
                                        Icon(
                                          Icons.chevron_right,
                                          size: 18,
                                          color: Color(0xFFCBCDCB),
                                        ),
                                    ],
                                  ),
                                ),
                              );
                            })
                          ],
                        ),
                      ),
                      if (el.hasBottom)
                        Container(height: 16, color: Color(0xFFF5F5F5)),
                    ],
                  );
                }).toList(),
              )
            ],
          ),
        ),
      ),
    );
  }
}
