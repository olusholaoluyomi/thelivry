import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:thelivry_mobile_app/generated/kyc/mutations.gql.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/graphql/client.dart';
import 'package:thelivry_mobile_app/screens/partner/kyc_transportation_type.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/input/input.dart';
import 'package:thelivry_mobile_app/widgets/partner/dashed_upload_card.dart.dart';
import 'package:thelivry_mobile_app/widgets/partner/kyc_heading.dart';
import 'package:thelivry_mobile_app/widgets/partner/upload_card.dart';

class KYCIDDocumentsScreen extends StatefulWidget {
  const KYCIDDocumentsScreen({super.key});
  static const route = '/kyc-id-documents';

  @override
  State<KYCIDDocumentsScreen> createState() => _KYCIDDocumentsScreenState();
}

class _KYCIDDocumentsScreenState extends State<KYCIDDocumentsScreen> {
  String formatDate(DateTime date) {
    return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
  }

  bool isFormValid = false;

  final _issueDateController = TextEditingController();

  final _expiryDateController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  String? selectedDocumentType;
  String issueDate = '';
  String expiryDate = '';
  String documentType = '';
  String idNumber = '';
  final TextEditingController documentTypeController = TextEditingController();

  Enum$IDType? selectedDocumentTypeEnum;
  final List<String> documentTypes = [
    'International Passport',
    'NIN Slip (National Identification Number)',
  ];
  Enum$IDType? documentTypeFromString(String value) {
    switch (value) {
      case 'International Passport':
        return Enum$IDType.InternationalPassport;
      case 'NIN Slip (National Identification Number)':
        return Enum$IDType.NIN;
      default:
        return null;
    }
  }

  bool uploadedFront = false;
  bool uploadedBack = false;
  bool uploadedSelfie = false;

  bool _isLoading = false;

  String _error = '';

  void _updateIdDocumentType() async {
    FocusScope.of(context).requestFocus(FocusNode());
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      setState(() {
        _isLoading = true;
        _error = '';
      });

      final res = await client.mutate$CreateKyc(Options$Mutation$CreateKyc(
          variables: Variables$Mutation$CreateKyc(
              createKycInput: Input$CreateKycInput(
        expiryDate: expiryDate,
        idNumber: idNumber,
        issueDate: issueDate,
        photoUrl: [],
        type: selectedDocumentTypeEnum!,
      ))));
      setState(() {
        _isLoading = false;
      });
      if (res.parsedData?.createKyc != null && mounted) {
        Navigator.of(context).pushNamed(KYCTransportationTypeScreen.route);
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
                    spacing: 16,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      KycHeading(
                        heading: "ID documents",
                        step: 2,
                        subHeading: "ID TYPE",
                      ),
                      Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            SizedBox(height: 10),
                            Input(
                              controller: documentTypeController,
                              hintText: 'Select document type',
                              suffixIcon: GestureDetector(
                                onTap: () async {
                                  final selected =
                                      await showModalBottomSheet<String>(
                                    context: context,
                                    builder: (context) {
                                      return ListView(
                                        shrinkWrap: true,
                                        children: documentTypes.map((group) {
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
                                    selectedDocumentType = selected;
                                    documentTypeController.text = selected;
                                    selectedDocumentTypeEnum =
                                        documentTypeFromString(selected);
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
                              onSaved: (value) => documentType = value!,
                              readOnly: true,
                            ),
                            SizedBox(height: 20),
                            Input(
                              hintText: ' Enter your ID number',
                              keyboardType: TextInputType.text,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Required';
                                }
                                return null;
                              },
                              onSaved: (value) => idNumber = value!,
                            ),
                            SizedBox(
                              height: 20,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Input(
                                    controller: _issueDateController,
                                    readOnly: true,
                                    suffixIcon: GestureDetector(
                                      onTap: () async {
                                        FocusScope.of(context).unfocus();
                                        final pickedDate = await showDatePicker(
                                          context: context,
                                          initialDate: DateTime(2000),
                                          firstDate: DateTime(1900),
                                          lastDate: DateTime.now(),
                                          initialDatePickerMode:
                                              DatePickerMode.year,
                                          initialEntryMode:
                                              DatePickerEntryMode.calendarOnly,
                                        );
                                        if (pickedDate != null) {
                                          _issueDateController.text =
                                              formatDate(pickedDate);
                                          issueDate = _issueDateController.text;
                                        }
                                      },
                                      child: const Icon(
                                        Icons.calendar_month,
                                        size: 20,
                                        color: Colors.black,
                                      ),
                                    ),
                                    hintText: 'Issue Date',
                                    validator: (value) {
                                      if (value == null ||
                                          value.trim().length < 2) {
                                        return 'Required';
                                      }
                                      return null;
                                    },
                                    onSaved: (value) => issueDate = value!,
                                  ),
                                ),
                                SizedBox(
                                  width: 15,
                                ),
                                Expanded(
                                  child: Input(
                                    controller: _expiryDateController,
                                    readOnly: true,
                                    suffixIcon: GestureDetector(
                                      onTap: () async {
                                        FocusScope.of(context).unfocus();
                                        final pickedDate = await showDatePicker(
                                          context: context,
                                          initialDate: DateTime(2000),
                                          firstDate: DateTime(1900),
                                          lastDate: DateTime.now(),
                                          initialDatePickerMode:
                                              DatePickerMode.year,
                                          initialEntryMode:
                                              DatePickerEntryMode.calendarOnly,
                                        );
                                        if (pickedDate != null) {
                                          _expiryDateController.text =
                                              formatDate(pickedDate);
                                          expiryDate =
                                              _expiryDateController.text;
                                        }
                                      },
                                      child: const Icon(
                                        Icons.calendar_month,
                                        size: 20,
                                        color: Colors.black,
                                      ),
                                    ),
                                    hintText: 'Expiry Date',
                                    validator: (value) {
                                      if (value == null ||
                                          value.trim().length < 2) {
                                        return 'Required';
                                      }
                                      return null;
                                    },
                                    onSaved: (value) => expiryDate = value!,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 20,
                            ),
                            Align(
                                alignment: Alignment.bottomLeft,
                                child: Text('Front Side of ID')),
                            const SizedBox(height: 10),
                            uploadedFront
                                ? UploadCard(
                                    uploadImageText: 'Front of card uploaded',
                                    onTap: () {
                                      setState(() => uploadedFront = false);
                                    })
                                : DashedUploadCard(
                                    title: 'Click to Upload Front Side of Card',
                                    subtitle: '(Max. File size:25MB)',
                                    icon: HugeIcon(
                                      icon: HugeIcons.strokeRoundedImageAdd02,
                                      size: 24.0,
                                      color: Colors.lightGreen,
                                    ),
                                    height: 126,
                                    onTap: () {
                                      setState(() => uploadedFront = true);
                                    },
                                  ),
                            SizedBox(
                              height: 20,
                            ),
                            Align(
                                alignment: Alignment.bottomLeft,
                                child: Text('Back Side of ID')),
                            const SizedBox(height: 10),
                            uploadedBack
                                ? UploadCard(
                                    uploadImageText: 'Back of card uploaded',
                                    onTap: () {
                                      setState(() => uploadedBack = false);
                                    })
                                : DashedUploadCard(
                                    title: 'Click to Upload Back Side of ID',
                                    subtitle: '(Max. File size:25MB)',
                                    icon: HugeIcon(
                                      icon: HugeIcons.strokeRoundedImageAdd02,
                                      size: 24.0,
                                      color: Colors.lightGreen,
                                    ),
                                    height: 126,
                                    onTap: () {
                                      setState(() => uploadedBack = true);
                                    },
                                  ),
                            SizedBox(
                              height: 20,
                            ),
                            Align(
                                alignment: Alignment.bottomLeft,
                                child: Text('Selfie with  ID')),
                            SizedBox(
                              height: 10,
                            ),
                            uploadedSelfie
                                ? UploadCard(
                                    uploadImageText: 'Selfie with ID uploaded',
                                    onTap: () {
                                      setState(() => uploadedSelfie = false);
                                    })
                                : DashedUploadCard(
                                    title:
                                        'Click to take a selfie of you holding your ID',
                                    subtitle: '(Max. File size:25MB)',
                                    icon: HugeIcon(
                                      icon: HugeIcons.strokeRoundedCamera01,
                                      size: 24.0,
                                      color: Colors.lightGreen,
                                    ),
                                    height: 126,
                                    onTap: () {
                                      setState(() => uploadedSelfie = true);
                                    },
                                  ),
                            SizedBox(
                              height: 40,
                            ),
                            if (_error.isNotEmpty) ...[
                              Container(
                                  padding: EdgeInsets.all(15),
                                  color: Color(0xFFFFE5D6),
                                  width: double.infinity,
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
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
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium!
                                            .copyWith(
                                              color: Color(0xFFD92D20),
                                            ),
                                      )),
                                    ],
                                  )),
                            ],
                            SizedBox(
                              height: 10,
                            ),
                            Button(
                              text: "Next",
                              loading: _isLoading,
                              onPressed: _updateIdDocumentType,
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ]),
          ),
        ),
      ),
    );
  }
}
