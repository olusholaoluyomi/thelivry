import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/widgets/appbar/appbar_wt.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/input/dropdown.dart';
import 'package:thelivry_mobile_app/widgets/input/input.dart';
import 'package:thelivry_mobile_app/widgets/partner/dashed_upload_card.dart.dart';
import 'package:thelivry_mobile_app/widgets/partner/upload_card.dart';

class DP<T> {
  final String label;
  final T value;
  DP({required this.label, required this.value});
}

List<DP<Enum$PackageDimension>> list = [
  DP(label: 'Small', value: Enum$PackageDimension.Small),
  DP(label: 'Medium', value: Enum$PackageDimension.Medium),
  DP(label: 'Large', value: Enum$PackageDimension.Large),
  DP(label: 'ExtraLarge', value: Enum$PackageDimension.ExtraLarge),
  DP(label: 'Huge', value: Enum$PackageDimension.Huge),
];

List<DP<Enum$PackageCondition>> cond = [
  DP(label: 'Fragile', value: Enum$PackageCondition.Fragile),
  DP(label: 'Perishable', value: Enum$PackageCondition.Perishable),
];

typedef MenuEntry = DropdownMenuEntry<Enum$PackageDimension>;
typedef MenuEntryCond = DropdownMenuEntry<Enum$PackageCondition>;

class EditPackageDetails extends StatefulWidget {
  final Function(Input$PackageInput package) onSave;
  const EditPackageDetails({super.key, required this.onSave});

  @override
  State<EditPackageDetails> createState() => _EditPackageDetailsState();
}

class _EditPackageDetailsState extends State<EditPackageDetails> {
  bool _uploadedRecipt = false;
  final _formKey = GlobalKey<FormState>();

  Input$PackageInput p = Input$PackageInput(
    quantity: 0,
    name: '',
    dimension: Enum$PackageDimension.Small,
  );

  static final List<MenuEntry> menuEntries = UnmodifiableListView<MenuEntry>(
    list.map((d) => MenuEntry(value: d.value, label: d.label)),
  );
  static final List<MenuEntryCond> menuEntriesCond =
      UnmodifiableListView<MenuEntryCond>(
    cond.map((d) => MenuEntryCond(value: d.value, label: d.label)),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWithTitle(
        title: "Package Details",
        leadingIcon: const Icon(
          Icons.close,
          size: 24,
          color: Color(0xFF5A5E5A),
        ),
      ),
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(FocusNode());
        },
        child: SingleChildScrollView(
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(left: 16.0, right: 16, top: 10),
              child: Column(
                spacing: 20,
                children: [
                  Form(
                    key: _formKey,
                    child: Column(
                      spacing: 10,
                      children: [
                        Column(
                          spacing: 10,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'What are you sending?',
                              style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16,
                                  height: 1.4,
                                  letterSpacing: -0.001),
                            ),
                            Input(
                              hintText: 'Type item name',
                              fillColor: Colors.grey.shade100,
                              onChanged: (val) {
                                setState(() {
                                  p = p.copyWith(name: val);
                                });
                              },
                              validator: notNull,
                            ),
                          ],
                        ),
                        Column(
                          spacing: 10,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Quantity',
                              style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16,
                                  height: 1.4,
                                  letterSpacing: -0.001),
                            ),
                            Input(
                              keyboardType: TextInputType.number,
                              hintText: 'Type quantity of items',
                              fillColor: Colors.grey.shade100,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Required';
                                }
                                return null;
                              },
                              onChanged: (val) {
                                if (val == '') {
                                  setState(() {
                                    p = p.copyWith(quantity: 0);
                                  });
                                  return;
                                }
                                setState(() {
                                  p = p.copyWith(quantity: double.parse(val));
                                });
                              },
                            ),
                          ],
                        ),
                        Column(
                          spacing: 10,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Package dimension',
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 16,
                                height: 1.4,
                                letterSpacing: -0.001,
                              ),
                            ),
                            Dropdown<Enum$PackageDimension>(
                              hintText: 'Select package size',
                              validator: (v) => v == null ? 'Required' : null,
                              onSelected: (value) {
                                setState(() {
                                  p = p.copyWith(dimension: value);
                                });
                              },
                              dropdownMenuEntries: menuEntries,
                            ),
                          ],
                        ),
                        Column(
                          spacing: 10,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                style: const TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                  height: 1.4,
                                  letterSpacing: -0.001,
                                  color: Colors.black,
                                ),
                                children: [
                                  const TextSpan(text: 'Estimated weight '),
                                  TextSpan(
                                    text: ' (optional)',
                                    style: const TextStyle(
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Input(
                              suffixIcon: Padding(
                                padding: const EdgeInsets.all(20),
                                child: Text(
                                  'kg',
                                  style: TextStyle(color: Colors.grey.shade500),
                                ),
                              ),
                              keyboardType: TextInputType.number,
                              hintText: 'Do you know the estimated weight?',
                              fillColor: Colors.grey.shade100,
                              onChanged: (val) {
                                setState(() {
                                  p = p.copyWith(
                                      estimatedWeight: double.parse(val));
                                });
                              },
                            ),
                          ],
                        ),
                        Column(
                          spacing: 10,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                style: const TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                  height: 1.4,
                                  letterSpacing: -0.001,
                                  color: Colors.black,
                                ),
                                children: [
                                  const TextSpan(text: 'Package receipt '),
                                  TextSpan(
                                    text: ' (if applicable)',
                                    style: const TextStyle(
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            _uploadedRecipt
                                ? UploadCard(
                                    uploadImageText: 'Package receipt image',
                                    onTap: () {
                                      setState(() => _uploadedRecipt = false);
                                    },
                                  )
                                : DashedUploadCard(
                                    title: 'Click to upload package receipt',
                                    subtitle: '(Max. File size: 25MB)',
                                    icon: HugeIcon(
                                      icon: HugeIcons.strokeRoundedCamera01,
                                      size: 24.0,
                                      color: Colors.lightGreen,
                                    ),
                                    height: 126,
                                    onTap: () {
                                      setState(() => _uploadedRecipt = true);
                                    },
                                  ),
                          ],
                        ),
                        Column(
                          spacing: 10,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                style: const TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                  height: 1.4,
                                  letterSpacing: -0.001,
                                  color: Colors.black,
                                ),
                                children: [
                                  const TextSpan(text: 'Package condition'),
                                  TextSpan(
                                    text: ' (optional)',
                                    style: const TextStyle(
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Dropdown<Enum$PackageCondition>(
                              hintText: 'Select package handling conditions',
                              onSelected: (value) {
                                setState(() {
                                  p = p.copyWith(condition: value);
                                });
                              },
                              dropdownMenuEntries: menuEntriesCond,
                            )
                          ],
                        ),
                        Column(
                          spacing: 10,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                style: const TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                  height: 1.4,
                                  letterSpacing: -0.001,
                                  color: Colors.black,
                                ),
                                children: [
                                  const TextSpan(text: 'Special Instructions '),
                                  TextSpan(
                                    text: ' (optional)',
                                    style: const TextStyle(
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Input(
                              fillColor: Colors.grey.shade100,
                              onChanged: (val) {
                                setState(() {
                                  p = p.copyWith(instruction: val);
                                });
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Button(
                    text: 'Save',
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        widget.onSave(p);
                        Navigator.of(context).pop();
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
