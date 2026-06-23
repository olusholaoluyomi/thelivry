import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thelivry_mobile_app/generated/auth/mutations.gql.dart';
import 'package:thelivry_mobile_app/generated/partner/mutations.gql.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/graphql/client.dart';
import 'package:thelivry_mobile_app/providers/home.dart';
import 'package:thelivry_mobile_app/screens/partner/kyc_id_documents.dart';
import 'package:thelivry_mobile_app/theme.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/input/input.dart';
import 'package:thelivry_mobile_app/widgets/partner/kyc_heading.dart';

class KYCPersonalDetailsScreen extends ConsumerStatefulWidget {
  const KYCPersonalDetailsScreen({super.key});
  static const route = '/kyc-personal-details';

  @override
  ConsumerState<KYCPersonalDetailsScreen> createState() =>
      _KYCPersonalDetailsScreenState();
}

enum Gender { male, female }

class _KYCPersonalDetailsScreenState
    extends ConsumerState<KYCPersonalDetailsScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _dobController = TextEditingController();
  final TextEditingController bloodGroupController = TextEditingController();

  String formatDate(DateTime date) {
    return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
  }

  String? selectedBloodGroup;
  Enum$BloodGroup? selectedBloodGroupEnum;
  String name = '';
  String email = '';
  String dob = '';
  String _emergencyNumber = '';
  Gender? selectedGender;

  final List<String> bloodGroups = [
    'AB-',
    'AB+',
    'A+',
    'A-',
    'B+',
    'B-',
    'O+',
    'O-'
  ];

  Enum$BloodGroup? bloodGroupFromString(String value) {
    const mapping = {
      'AB-': Enum$BloodGroup.ABnegative,
      'AB+': Enum$BloodGroup.ABpositive,
      'A-': Enum$BloodGroup.Anegative,
      'A+': Enum$BloodGroup.Apositive,
      'B-': Enum$BloodGroup.Bnegative,
      'B+': Enum$BloodGroup.Bpositive,
      'O-': Enum$BloodGroup.Onegative,
      'O+': Enum$BloodGroup.Opositive,
    };

    return mapping[value];
  }

  String genderToString(Gender? gender) {
    const mapping = {
      Gender.male: "Male",
      Gender.female: "Female",
    };
    return mapping[gender] ?? "";
  }

  bool _isLoading = false;
  String _error = '';

  bool isFormValid = false;

  void _updateKycPersonalDetails() async {
    FocusScope.of(context).requestFocus(FocusNode());
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      setState(() {
        _isLoading = true;
        _error = '';
      });

      final partnerRes = await client
          .mutate$UpdatePartnerDetail(Options$Mutation$UpdatePartnerDetail(
              variables: Variables$Mutation$UpdatePartnerDetail(
                  updatePartnerDetailInput: Input$UpdatePartnerDetailInput(
        emergencyNumber: _emergencyNumber,
        bloodGroup: selectedBloodGroupEnum,
      ))));
      final updateMeRes = await client.mutate$UpdateMe(
          Options$Mutation$UpdateMe(
              variables: Variables$Mutation$UpdateMe(
                  updateUserInput: Input$UpdateUserInput(
                      dateOfBirth: dob,
                      gender: genderToString(selectedGender)))));

      setState(() {
        _isLoading = false;
      });
      if (partnerRes.parsedData?.updatePartnerDetail != null &&
          updateMeRes.parsedData?.updateMe != null &&
          mounted) {
        Navigator.of(context).pushNamed(KYCIDDocumentsScreen.route);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(userProvider);
    final fullname = "${user!.firstName} ${user.lastName}";

    return Scaffold(
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 60),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    KycHeading(
                      heading: "Personal details",
                      step: 1,
                      subHeading: "BASIC DETAILS",
                    ),
                    Form(
                      key: _formKey,
                      child: Column(
                        spacing: 10,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Input(
                            initialValue: fullname,
                            readOnly: true,
                            prefixIcon: const Icon(Icons.person, size: 20),
                            hintText: 'Enter your name',
                            validator: (value) {
                              if (value == null || value.trim().length < 2) {
                                return 'Required';
                              }
                              return null;
                            },
                            onSaved: (value) => name = value!,
                          ),
                          Input(
                            readOnly: true,
                            initialValue: user.email,
                            prefixIcon: const Icon(Icons.mail, size: 20),
                            hintText: 'Enter your email address',
                            keyboardType: TextInputType.emailAddress,
                            validator: (value) {
                              if (value == null || value.trim().length < 2) {
                                return 'Required';
                              }
                              return null;
                            },
                            onSaved: (value) => email = value!,
                          ),
                          Input(
                            controller: _dobController,
                            readOnly: true,
                            suffixIcon: GestureDetector(
                              onTap: () async {
                                FocusScope.of(context).unfocus();
                                final pickedDate = await showDatePicker(
                                  context: context,
                                  initialDate: DateTime(2000),
                                  firstDate: DateTime(1900),
                                  lastDate: DateTime.now(),
                                  initialDatePickerMode: DatePickerMode.year,
                                  initialEntryMode:
                                      DatePickerEntryMode.calendarOnly,
                                );
                                if (pickedDate != null) {
                                  _dobController.text = formatDate(pickedDate);
                                  dob = _dobController.text;
                                }
                              },
                              child: const Icon(
                                Icons.calendar_month,
                                size: 20,
                                color: Colors.black,
                              ),
                            ),
                            hintText: 'Select your date of birth',
                            validator: (value) {
                              if (value == null || value.trim().length < 2) {
                                return 'Required';
                              }
                              return null;
                            },
                            onSaved: (value) => dob = value!,
                          ),
                          Input(
                            controller: bloodGroupController,
                            hintText: 'Select blood group',
                            suffixIcon: GestureDetector(
                              onTap: () async {
                                final selected =
                                    await showModalBottomSheet<String>(
                                  context: context,
                                  builder: (context) {
                                    return ListView(
                                      shrinkWrap: true,
                                      children: bloodGroups.map((group) {
                                        return ListTile(
                                          title: Text(group),
                                          onTap: () =>
                                              Navigator.pop(context, group),
                                        );
                                      }).toList(),
                                    );
                                  },
                                );

                                if (selected != null) {
                                  setState(() {
                                    selectedBloodGroup = selected;
                                    bloodGroupController.text = selected;
                                    selectedBloodGroupEnum =
                                        bloodGroupFromString(selected);
                                  });
                                  // print("Selected blood group: $selected");
                                  // print("Mapped enum: $selectedBloodGroupEnum");
                                }
                              },
                              child: const Icon(
                                Icons.arrow_drop_down,
                                color: Colors.black,
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Required';
                              }
                              return null;
                            },
                            onSaved: (value) => selectedBloodGroup = value,
                            readOnly: true,
                          ),
                          Input(
                            hintText: ' Enter emergency number',
                            keyboardType: TextInputType.phone,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Required';
                              }
                              return null;
                            },
                            onSaved: (value) => _emergencyNumber = value!,
                          ),
                          Column(
                            spacing: 8,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Select Gender',
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                              Row(
                                spacing: 16,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Radio<Gender>(
                                        value: Gender.male,
                                        groupValue: selectedGender,
                                        activeColor:
                                            appTheme.colorScheme.secondary,
                                        onChanged: (Gender? value) {
                                          setState(() {
                                            selectedGender = value;
                                          });
                                        },
                                      ),
                                      const Text('Male'),
                                    ],
                                  ),
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Radio<Gender>(
                                        value: Gender.female,
                                        groupValue: selectedGender,
                                        activeColor:
                                            appTheme.colorScheme.secondary,
                                        onChanged: (Gender? value) {
                                          setState(() {
                                            selectedGender = value;
                                          });
                                        },
                                      ),
                                      const Text('Female'),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                if (_error.isNotEmpty) ...[
                  Container(
                    padding: EdgeInsets.all(15),
                    color: Color(0xFFFFE5D6),
                    width: double.infinity,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      spacing: 10,
                      children: [
                        Icon(
                          Icons.info_outline,
                          size: 24,
                          color: Color(0xFFD92D20),
                        ),
                        Flexible(
                            child: Text(
                          _error,
                          style:
                              Theme.of(context).textTheme.bodyMedium!.copyWith(
                                    color: Color(0xFFD92D20),
                                  ),
                        )),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 30),
                Button(
                  text: "Next",
                  loading: _isLoading,
                  onPressed: _updateKycPersonalDetails,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
