import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:thelivry_mobile_app/generated/auth/mutations.gql.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/generated/auth/queries.gql.dart';
import 'package:thelivry_mobile_app/graphql/client.dart';
import 'package:thelivry_mobile_app/providers/home.dart';
import 'package:thelivry_mobile_app/widgets/appbar/appbar_wt.dart';
import 'package:thelivry_mobile_app/widgets/date_picker/date_picker.dart';
import 'package:thelivry_mobile_app/widgets/profile/update_email.dart';
import 'package:thelivry_mobile_app/widgets/profile/update_names.dart';
import 'package:intl/intl.dart';
import 'package:thelivry_mobile_app/widgets/toast/toast.dart';

class PersonalInfoScreen extends ConsumerStatefulWidget {
  const PersonalInfoScreen({super.key});
  static const route = '/personal-info';

  @override
  ConsumerState<PersonalInfoScreen> createState() => _PersonalInfoScreenState();
}

class _PersonalInfoScreenState extends ConsumerState<PersonalInfoScreen> {
  @override
  Widget build(BuildContext context) {
    final user = ref.watch(userProvider);

    return Scaffold(
      appBar: AppBarWithTitle(title: 'Personal Information'),
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(FocusNode());
        },
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 30),
          child: Column(
            spacing: 10,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    border: Border.all(color: Color(0xFFE5E6E5)),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: CircleAvatar(
                      radius: 30,
                      backgroundColor: Color(0xFFF5F5F5),
                      child: Text(
                        user == null
                            ? ''
                            : '${user.firstName.split('')[0]}${user.lastName.split('')[0]}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                  ),
                ),
              ),
              Column(
                spacing: 8,
                children: [
                  GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                          showDragHandle: true,
                          useSafeArea: true,
                          backgroundColor: Colors.white,
                          isScrollControlled: true,
                          context: context,
                          builder: (BuildContext context) {
                            return Padding(
                              padding: EdgeInsets.only(
                                bottom:
                                    MediaQuery.of(context).viewInsets.bottom,
                              ),
                              child: SingleChildScrollView(
                                child: UpdateName(user: user),
                              ),
                            );
                          });
                    },
                    child: Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Color(0xFFE5E6E5)),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 8,
                            children: [
                              Text(
                                'Account name',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall!
                                    .copyWith(
                                      color: Color(0xFF7D827D),
                                      fontWeight: FontWeight.w500,
                                    ),
                              ),
                              Text(
                                user == null
                                    ? ''
                                    : '${user.firstName} ${user.lastName}',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge!
                                    .copyWith(color: Color(0xFF5A5E5A)),
                              ),
                            ],
                          ),
                          Icon(
                            Iconsax.edit_2,
                            size: 18,
                            color: Color(0xFF7D827D),
                          ),
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    child: Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Color(0xFFE5E6E5)),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 8,
                            children: [
                              Text(
                                'Phone number',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall!
                                    .copyWith(
                                      color: Color(0xFF7D827D),
                                      fontWeight: FontWeight.w500,
                                    ),
                              ),
                              Row(
                                spacing: 4,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    user == null
                                        ? ''
                                        : user.phoneNumber == null
                                            ? ''
                                            : '${user.phoneNumber}',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyLarge!
                                        .copyWith(color: Color(0xFF5A5E5A)),
                                  ),
                                  if (user != null && user.isPhoneVerified)
                                    Icon(
                                      Iconsax.verify_copy,
                                      size: 16,
                                      color: Color(0xFF76BC76),
                                    ),
                                ],
                              ),
                            ],
                          ),
                          Icon(
                            Iconsax.edit_2,
                            size: 18,
                            color: Color(0xFF7D827D),
                          ),
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      if (user != null &&
                          !user.accountTypes
                              .contains(Enum$AccountType.GOOGLE)) {
                        showModalBottomSheet(
                            showDragHandle: true,
                            useSafeArea: true,
                            backgroundColor: Colors.white,
                            isScrollControlled: true,
                            context: context,
                            builder: (BuildContext context) {
                              return Padding(
                                padding: EdgeInsets.only(
                                  bottom:
                                      MediaQuery.of(context).viewInsets.bottom,
                                ),
                                child: SingleChildScrollView(
                                  child: UpdateEmail(user: user),
                                ),
                              );
                            });
                      } else {
                        ToastService().show(
                          context: context,
                          message:
                              'this account has a google sign in option, you are not allowed to change your email.',
                          type: ToastType.info,
                          duration: Duration(seconds: 5),
                        );
                      }
                    },
                    child: Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Color(0xFFE5E6E5)),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 8,
                            children: [
                              Text(
                                'Email',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall!
                                    .copyWith(
                                      color: Color(0xFF7D827D),
                                      fontWeight: FontWeight.w500,
                                    ),
                              ),
                              Row(
                                spacing: 4,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    user == null ? '' : user.email,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyLarge!
                                        .copyWith(color: Color(0xFF5A5E5A)),
                                  ),
                                  if (user != null && user.isEmailVerified)
                                    Icon(
                                      Iconsax.verify_copy,
                                      size: 16,
                                      color: Color(0xFF76BC76),
                                    ),
                                ],
                              ),
                            ],
                          ),
                          Icon(
                            Iconsax.edit_2,
                            size: 18,
                            color: Color(0xFF7D827D),
                          ),
                        ],
                      ),
                    ),
                  ),
                  PlatformDatePicker(
                    onSelect: (dt) async {
                      final res = await client.mutate$UpdateMe(
                        Options$Mutation$UpdateMe(
                          variables: Variables$Mutation$UpdateMe(
                            updateUserInput: Input$UpdateUserInput(
                              dateOfBirth: DateFormat('yyyy-MM-dd').format(dt),
                            ),
                          ),
                        ),
                      );

                      if (!res.hasException) {
                        if (context.mounted) {
                          ToastService().show(
                            context: context,
                            message: 'Date of birth updated',
                            type: ToastType.success,
                          );
                        }
                        final userJS =
                            user!.copyWith(dateOfBirth: dt.toString());
                        ref.read(userProvider.notifier).set(userJS);
                      }

                      // else {
                      //   if (context.mounted) {
                      //     ToastService().show(
                      //       context: context,
                      //       message: res.error ?? '',
                      //       type: ToastType.error,
                      //     );
                      //   }
                      // }
                    },
                    child: Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Color(0xFFE5E6E5)),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 8,
                            children: [
                              Text(
                                'Date of birth',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall!
                                    .copyWith(
                                      color: Color(0xFF7D827D),
                                      fontWeight: FontWeight.w500,
                                    ),
                              ),
                              Text(
                                user == null
                                    ? ''
                                    : user.dateOfBirth == null
                                        ? ''
                                        : DateFormat('yyyy-MM-dd').format(
                                            DateTime.parse(
                                                user.dateOfBirth ?? '')),
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge!
                                    .copyWith(color: Color(0xFF5A5E5A)),
                              ),
                            ],
                          ),
                          Icon(
                            Iconsax.edit_2,
                            size: 18,
                            color: Color(0xFF7D827D),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
