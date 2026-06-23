import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/screens/partner/kyc_detail_submitted.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/input/input.dart';
import 'package:thelivry_mobile_app/widgets/partner/kyc_heading.dart';

class KYCOperationAreaScreen extends StatefulWidget {
  const KYCOperationAreaScreen({super.key});

  static const route = '/kyc-operation-area';

  @override
  State<KYCOperationAreaScreen> createState() => _KYCOperationAreaScreenState();
}

class _KYCOperationAreaScreenState extends State<KYCOperationAreaScreen> {
  final _formKey = GlobalKey<FormState>();
  String stateOfOperation = '';
  String lgaOfOperation = '';
  String selectPreferredRegionOfOperation = '';
  final List<String> stateOfOperationOptions = [
    'Ondo State',
    'Lagos State',
    'Ogun State',
    'Ekiti State',
    'Osun State',
    'Oyo State',
  ];

  final List<String> lgaOfOperationOptions = [
    'Akure North',
    'Akure South',
    'Owo',
    'Idanre',
    'Ifedore',
    'Irele',
  ];

  final List<String> preferredRegionOfOperationOptions = [
    'South West',
    'South East',
    'North Central',
    'North West',
    'North East',
  ];
  final TextEditingController stateOfOperationController =
      TextEditingController();
  final TextEditingController lgaOfOperationController =
      TextEditingController();
  final TextEditingController preferredRegionOfOperationController =
      TextEditingController();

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
                      heading: "Operation area",
                      step: 4,
                      subHeading: "WORK ROUTE",
                    ),
                    Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 8,
                        children: [
                          SizedBox(
                            height: 10,
                          ),
                          Input(
                            controller: stateOfOperationController,
                            prefixIcon: const Icon(Icons.map_rounded, size: 14),
                            hintText: 'Select your state of operation',
                            suffixIcon: GestureDetector(
                              onTap: () async {
                                final selected =
                                    await showModalBottomSheet<String>(
                                  context: context,
                                  builder: (context) {
                                    return ListView(
                                      shrinkWrap: true,
                                      children:
                                          stateOfOperationOptions.map((group) {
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
                                  stateOfOperationController.text = selected;
                                }
                              },
                              child: const Icon(
                                Icons.arrow_drop_down,
                                color: Colors.black,
                              ),
                            ),
                            // validator: (value) {
                            //   if (value == null || value.isEmpty) {
                            //     return 'Required';
                            //   }
                            //   return null;
                            // },
                            onSaved: (value) => stateOfOperation = value!,
                            readOnly: true,
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Input(
                            controller: lgaOfOperationController,
                            prefixIcon: const Icon(Icons.location_on_outlined,
                                size: 14),
                            hintText: 'Select LGA of operation',
                            suffixIcon: GestureDetector(
                              onTap: () async {
                                final selected =
                                    await showModalBottomSheet<String>(
                                  context: context,
                                  builder: (context) {
                                    return ListView(
                                      shrinkWrap: true,
                                      children:
                                          lgaOfOperationOptions.map((group) {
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
                                  lgaOfOperationController.text = selected;
                                }
                              },
                              child: const Icon(
                                Icons.arrow_drop_down,
                                color: Colors.black,
                              ),
                            ),
                            // validator: (value) {
                            //   if (value == null || value.isEmpty) {
                            //     return 'Required';
                            //   }
                            //   return null;
                            // },
                            onSaved: (value) => stateOfOperation = value!,
                            readOnly: true,
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Input(
                            controller: stateOfOperationController,
                            prefixIcon: const Icon(
                              Icons.local_shipping,
                              size: 14,
                            ),
                            hintText: 'Select your state of operation',
                            suffixIcon: GestureDetector(
                              onTap: () async {
                                final selected =
                                    await showModalBottomSheet<String>(
                                  context: context,
                                  builder: (context) {
                                    return ListView(
                                      shrinkWrap: true,
                                      children:
                                          stateOfOperationOptions.map((group) {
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
                                  stateOfOperationController.text = selected;
                                }
                              },
                              child: const Icon(
                                Icons.arrow_drop_down,
                                color: Colors.black,
                              ),
                            ),
                            // validator: (value) {
                            //   if (value == null || value.isEmpty) {
                            //     return 'Required';
                            //   }
                            //   return null;
                            // },
                            onSaved: (value) => stateOfOperation = value!,
                            readOnly: true,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Button(
                  text: "Next",
                  onPressed: () {
                    Navigator.of(context)
                        .pushReplacementNamed(KycDetailSubmittedScreen.route);
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
