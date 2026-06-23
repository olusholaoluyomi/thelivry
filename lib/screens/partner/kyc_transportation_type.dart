import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:thelivry_mobile_app/generated/partner/mutations.gql.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/graphql/client.dart';
import 'package:thelivry_mobile_app/screens/partner/kyc_operation_area.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/input/input.dart';
import 'package:thelivry_mobile_app/widgets/partner/dashed_upload_card.dart.dart';
import 'package:thelivry_mobile_app/widgets/partner/kyc_heading.dart';
import 'package:thelivry_mobile_app/widgets/partner/upload_card.dart';
import 'package:thelivry_mobile_app/widgets/partner/weight_category_card.dart';

enum WeightCategory {
  lightweight,
  moderate,
  heavyweight,
}

class KYCTransportationTypeScreen extends ConsumerStatefulWidget {
  const KYCTransportationTypeScreen({super.key});
  static const route = '/kyc-transportation-type';

  @override
  ConsumerState<KYCTransportationTypeScreen> createState() =>
      _KYCTransportationTypeScreenState();
}

class _KYCTransportationTypeScreenState
    extends ConsumerState<KYCTransportationTypeScreen> {
  Enum$VehicleType? selectedvechileTypeEnum;
  final TextEditingController vechileTypeController = TextEditingController();
  String vechileColor = '';
  double? manufacturingYear;

  String registrationNumber = '';
  String vechileModel = '';
  WeightCategory? selectedCategory;

  bool _uploadedFront = false;
  bool _uploadedBack = false;
  final _formKey = GlobalKey<FormState>();
  String? selectedvechileType;
  bool _isLoading = false;
  String _error = '';

  final List<String> vechileType = [
    'car',
  ];

  Enum$WeightType? mapWeightCategory(WeightCategory? category) {
    switch (category) {
      case WeightCategory.lightweight:
        return Enum$WeightType.Lightweight;
      case WeightCategory.moderate:
        return Enum$WeightType.Moderateweight;
      case WeightCategory.heavyweight:
        return Enum$WeightType.Heavyweight;

      default:
        return null;
    }
  }

  Enum$VehicleType? vechileTypeFromString(String value) {
    switch (value) {
      case 'car':
        return Enum$VehicleType.car;
      default:
        return null;
    }
  }

  void _updateTransportationType() async {
    FocusScope.of(context).requestFocus(FocusNode());
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      setState(() {
        _isLoading = true;
        _error = '';
      });

      final res = await client.mutate$UpdatePartnerDetail(
        Options$Mutation$UpdatePartnerDetail(
          variables: Variables$Mutation$UpdatePartnerDetail(
            updatePartnerDetailInput: Input$UpdatePartnerDetailInput(
              transportation: Input$TransportationInput(
                  color: vechileColor,
                  manufactureYear: manufacturingYear ?? 00,
                  photoUrl: [],
                  registerationNumber: registrationNumber,
                  type: selectedvechileTypeEnum!,
                  weightType: mapWeightCategory(selectedCategory)!),
            ),
          ),
        ),
      );

      setState(() {
        _isLoading = false;
      });
      if (res.parsedData?.updatePartnerDetail != null) {
        Navigator.of(context).pushNamed(KYCOperationAreaScreen.route);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(FocusNode());
        },
        child: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.only(
              left: 16,
              right: 16,
              top: 70,
              bottom: 60,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    KycHeading(
                      heading: "Transportation type",
                      step: 3,
                      subHeading: "VEHICLE VERIFICATION",
                    ),
                    Form(
                      key: _formKey,
                      child: Column(
                        spacing: 8,
                        children: [
                          const SizedBox(height: 10),
                          Input(
                            hintText: "Enter Vehicle type",
                            readOnly: true,
                            controller: vechileTypeController,
                            prefixIcon: const Icon(
                              Icons.local_shipping,
                              size: 14,
                            ),
                            suffixIcon: GestureDetector(
                              onTap: () async {
                                final selected =
                                    await showModalBottomSheet<String>(
                                  context: context,
                                  builder: (context) {
                                    return ListView(
                                      shrinkWrap: true,
                                      children: vechileType.map((group) {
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
                                    selectedvechileType = selected;
                                    vechileTypeController.text = selected;
                                    selectedvechileTypeEnum =
                                        vechileTypeFromString(selected);
                                  });
                                }
                              },
                              child: const Icon(
                                Icons.arrow_drop_down,
                                color: Colors.black,
                              ),
                            ),
                            onSaved: (value) => selectedvechileType = value,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your transportation type';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 10),
                          Input(
                            hintText: "Select Vehicle model",
                            prefixIcon: const Icon(
                              Icons.local_shipping,
                              size: 14,
                            ),
                            onSaved: (value) => vechileModel = value!,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your vechile type';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 10),
                          Input(
                            hintText: "Enter Vehicle color",
                            prefixIcon: const Icon(
                              Icons.local_shipping,
                              size: 14,
                            ),
                            onSaved: (value) => vechileColor = value!,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your transportation type';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 10),
                          Input(
                              hintText: 'Registration number',
                              onSaved: (value) => registrationNumber = value!,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your registration number';
                                }
                                return null;
                              }),
                          SizedBox(height: 10),
                          Input(
                              keyboardType: TextInputType.number,
                              hintText: 'Year of manufacture',
                              onSaved: (value) => manufacturingYear =
                                  double.tryParse(value ?? ''),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your year of manufacture';
                                }
                                return null;
                              }),
                          SizedBox(height: 20),
                          SizedBox(height: 10),
                          Row(
                            spacing: 8,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () => setState(() => selectedCategory =
                                      WeightCategory.lightweight),
                                  child: WeightCategoryCard(
                                    iconPath: selectedCategory ==
                                            WeightCategory.lightweight
                                        ? 'assets/images/orange-box.svg'
                                        : 'assets/images/d-box.svg',
                                    title: 'Lightweight',
                                    description:
                                        'Item weighing less than 1kg - 10kg',
                                    isSelected: selectedCategory ==
                                        WeightCategory.lightweight,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: GestureDetector(
                                  onTap: () => setState(() => selectedCategory =
                                      WeightCategory.moderate),
                                  child: WeightCategoryCard(
                                    iconPath: selectedCategory ==
                                            WeightCategory.moderate
                                        ? 'assets/images/orange-box.svg'
                                        : 'assets/images/d-box.svg',
                                    title: 'Moderate',
                                    description: 'Item weighing 10kg - 20kg',
                                    isSelected: selectedCategory ==
                                        WeightCategory.moderate,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: GestureDetector(
                                  onTap: () => setState(() => selectedCategory =
                                      WeightCategory.heavyweight),
                                  child: WeightCategoryCard(
                                    iconPath: selectedCategory ==
                                            WeightCategory.heavyweight
                                        ? 'assets/images/orange-box.svg'
                                        : 'assets/images/d-box.svg',
                                    title: 'Heavyweight',
                                    description: 'Item weighing 25kg - 50kg',
                                    isSelected: selectedCategory ==
                                        WeightCategory.heavyweight,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Align(
                            alignment: Alignment.bottomLeft,
                            child: Text('Upload vehicle image (Front)'),
                          ),
                          const SizedBox(height: 5),
                          _uploadedFront
                              ? UploadCard(
                                  uploadImageText: 'Front of vehicle image',
                                  onTap: () {
                                    setState(() => _uploadedFront = false);
                                  },
                                )
                              : DashedUploadCard(
                                  title: 'Click to upload front of vehicle',
                                  subtitle: '(Max. File size: 25MB)',
                                  icon: HugeIcon(
                                    icon: HugeIcons.strokeRoundedCamera01,
                                    size: 24.0,
                                    color: Colors.lightGreen,
                                  ),
                                  height: 126,
                                  onTap: () {
                                    setState(() => _uploadedFront = true);
                                  },
                                ),
                          const SizedBox(height: 10),
                          Align(
                            alignment: Alignment.bottomLeft,
                            child: Text('Upload vehicle image (Back)'),
                          ),
                          const SizedBox(height: 5),
                          _uploadedBack
                              ? UploadCard(
                                  uploadImageText: 'Back of vehicle image',
                                  onTap: () {
                                    setState(() => _uploadedBack = false);
                                  },
                                )
                              : DashedUploadCard(
                                  title: 'Click to upload back of vehicle',
                                  subtitle: '(Max. File size: 25MB)',
                                  icon: HugeIcon(
                                    icon: HugeIcons.strokeRoundedCamera01,
                                    size: 24.0,
                                    color: Colors.lightGreen,
                                  ),
                                  height: 126,
                                  onTap: () {
                                    setState(() => _uploadedBack = true);
                                  },
                                ),
                          SizedBox(
                            height: 10,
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
                SizedBox(height: 20),
                Button(
                  text: "Next",
                  loading: _isLoading,
                  onPressed: _updateTransportationType,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
