import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thelivry_mobile_app/generated/delivery/mutations.gql.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/graphql/client.dart';
import 'package:thelivry_mobile_app/providers/delivery.dart';
import 'package:thelivry_mobile_app/screens/user/delivery/ongoing.dart';
import 'package:thelivry_mobile_app/widgets/appbar/appbar_wt.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/delivery/package_delivery/utils.dart';

import 'package:thelivry_mobile_app/widgets/delivery/package_item.dart';
import 'package:thelivry_mobile_app/widgets/delivery/section_header.dart';
import 'package:thelivry_mobile_app/widgets/input/input.dart';
import 'package:thelivry_mobile_app/widgets/map/location_picker.dart';

class DeliveryInformation extends ConsumerStatefulWidget {
  const DeliveryInformation({super.key});

  @override
  ConsumerState<DeliveryInformation> createState() =>
      _DeliveryInformationState();
}

class _DeliveryInformationState extends ConsumerState<DeliveryInformation> {
  final _formKey = GlobalKey<FormState>();
  String _name = '';
  String _phone = '';
  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    final delivery = ref.watch(deliveryProvider);
    final setDelivery = ref.watch(deliveryProvider.notifier);

    return Scaffold(
      appBar: AppBarWithTitle(
        title: "Delivery Information",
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
          padding:
              const EdgeInsets.only(top: 24, left: 16, right: 16, bottom: 48),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            spacing: 10,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 5,
                children: [
                  Text(
                    'Pickup location',
                    style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        color: Color(0xFF1A1A1A),
                        height: 1.4,
                        letterSpacing: -0.001),
                  ),
                  LocationPicker(
                    value: delivery?.pickUp?.address ?? '',
                    placeHolder: "Set Pickup location",
                    onLocationSelect: (address, coordinates) {
                      setDelivery.set(
                        delivery!.copyWith(
                          pickUp: Input$LocationInput(
                            address: address,
                            coordinates: coordinates,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 5,
                children: [
                  Text(
                    'Delivery location',
                    style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        color: Color(0xFF1A1A1A),
                        height: 1.4,
                        letterSpacing: -0.001),
                  ),
                  LocationPicker(
                    value: delivery?.dropOff.address ?? '',
                    placeHolder: "Set Delivery Location",
                    onLocationSelect: (address, coordinates) {
                      setDelivery.set(
                        delivery!.copyWith(
                          dropOff: Input$LocationInput(
                            address: address,
                            coordinates: coordinates,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
              SectionHeader(
                text: 'Receipient details',
                lineColor: Colors.grey.shade400,
                spacing: 12,
              ),
              Form(
                key: _formKey,
                child: Column(
                  spacing: 10,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 5,
                      children: [
                        Text(
                          'Recipient name',
                          style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                              color: Color(0xFF1A1A1A),
                              height: 1.4,
                              letterSpacing: -0.001),
                        ),
                        Input(
                          initialValue: delivery?.recipient?.name,
                          hintText: 'Recipient Name',
                          onChanged: (value) {
                            _name = value;
                          },
                          validator: (value) {
                            if (_phone != '') {
                              if (value == null ||
                                  value.isEmpty ||
                                  value.trim().length <= 1) {
                                return 'Required';
                              }
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 5,
                      children: [
                        Text(
                          'Recipient phone number',
                          style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                              color: Color(0xFF1A1A1A),
                              height: 1.4,
                              letterSpacing: -0.001),
                        ),
                        Input(
                          initialValue: delivery?.recipient?.phoneNumber,
                          hintText: 'phone number',
                          onChanged: (value) {
                            _phone = value;
                          },
                          validator: (value) {
                            if (_name != '') {
                              if (value == null ||
                                  value.isEmpty ||
                                  value.trim().length <= 1) {
                                return 'Required';
                              }
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Column(
                spacing: 5,
                children: [
                  SectionHeader(
                    text: 'Package Information',
                    lineColor: Colors.grey.shade400,
                    spacing: 12,
                  ),
                  Column(
                    children: delivery?.packages?.asMap().entries.map((el) {
                          final index = el.key;
                          return PackageItem(
                            key: ValueKey(index),
                            quantity: el.value.quantity.toStringAsFixed(0),
                            description:
                                '${el.value.condition != null ? "${condition[el.value.condition]} " : ''} ${el.value.name}, ${el.value.estimatedWeight != null ? "estimated to be ${el.value.estimatedWeight!.toStringAsFixed(0)}kg and" : ''} ${dimensions[el.value.dimension]} dimension',
                            onTap: () => {
                              // setState(() {
                              //   _selected = el.value;
                              //   _screen = Screen.packageDetail;
                              // })
                            },
                            onEdit: () => (),
                            onDelete: () {
                              if (index > 0) {
                                final existing = delivery.packages!;
                                final updatedPackages = List.of(existing)
                                  ..removeAt(index);
                                setDelivery.set(
                                  delivery.copyWith(
                                    packages: updatedPackages,
                                  ),
                                );
                              }
                            },
                          );
                        }).toList() ??
                        [],
                  ),
                ],
              ),
              SizedBox(
                height: 30,
              ),
              Button(
                text: 'Continue',
                loading: _loading,
                disabled: _loading,
                onPressed: () async {
                  FocusScope.of(context).requestFocus(FocusNode());
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    setDelivery.set(
                      delivery!.copyWith(
                        recipient: Input$RecipientInput(
                          name: _name,
                          phoneNumber: _phone,
                        ),
                      ),
                    );

                    // create delivery
                    setState(() => _loading = true);
                    final res = await client.mutate$CreateDelivery(
                      Options$Mutation$CreateDelivery(
                        variables: Variables$Mutation$CreateDelivery(
                          createDeliveryInput: delivery,
                        ),
                      ),
                    );
                    setState(() => _loading = false);
                    if (!context.mounted) return;

                    if (!res.hasException) {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (_) => OngoingDeliveryScreen(
                            deliveryId:
                                res.parsedData?.createDelivery.deliveryId ?? '',
                          ),
                        ),
                        ModalRoute.withName('/home'),
                      );
                    }
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
