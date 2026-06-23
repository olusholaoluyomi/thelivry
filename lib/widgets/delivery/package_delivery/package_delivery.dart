import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/providers/delivery.dart';
import 'package:thelivry_mobile_app/widgets/delivery/package_delivery/confirm_delivery_details.dart';
import 'package:thelivry_mobile_app/widgets/delivery/package_delivery/delivery_information.dart';
import 'package:thelivry_mobile_app/widgets/delivery/package_delivery/package_information.dart';
import 'package:thelivry_mobile_app/widgets/map/location_picker.dart';
import 'package:thelivry_mobile_app/widgets/delivery/package_delivery/receipient_information.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/input/grey_radio_button.dart';
import 'package:thelivry_mobile_app/widgets/toast/toast.dart';

enum Screen {
  base,
  packageInfo,
  recipientInfo,
  confirmDeliveryDetails,
}

class PackageDelivery extends ConsumerStatefulWidget {
  final void Function()? onTap;
  const PackageDelivery({super.key, this.onTap});

  @override
  ConsumerState<PackageDelivery> createState() => _PackageDeliveryState();
}

class _PackageDeliveryState extends ConsumerState<PackageDelivery> {
  String? selectedValue = 'someone_else';
  bool _isRecipient = false;
  Screen _screen = Screen.base;
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    if (_screen == Screen.confirmDeliveryDetails) {
      return ConfirmDeliveryDetails(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DeliveryInformation(),
            ),
          );
        },
        onClose: () {
          setState(() {
            _screen = Screen.base;
          });
        },
      );
    }
    if (_screen == Screen.recipientInfo) {
      return PackageReceipientInformation(
        onPressed: () {
          setState(() {
            _screen = Screen.packageInfo;
          });
        },
        onClose: () {
          setState(() {
            _screen = Screen.base;
          });
        },
      );
    }
    if (_screen == Screen.packageInfo) {
      return PackageInformation(
        onPressed: () {
          setState(() {
            _screen = Screen.confirmDeliveryDetails;
          });
        },
        onClose: () {
          setState(() {
            _screen = Screen.base;
          });
        },
      );
    }
    final delivery = ref.watch(deliveryProvider);
    final setDelivery = ref.watch(deliveryProvider.notifier);

    return Column(
      spacing: 20,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Expanded(
              child: Text(
                "Package delivery",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 20,
                  height: 1.2,
                  letterSpacing: -0.002,
                ),
              ),
            ),
            GestureDetector(
              onTap: widget.onTap,
              child: const Icon(Icons.close, size: 20),
            ),
          ],
        ),
        Form(
          key: _formKey,
          child: Column(
            spacing: 20,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 10,
                children: [
                  const Text(
                    'Pickup location',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 18,
                      height: 1.4,
                      letterSpacing: -0.001,
                    ),
                  ),
                  LocationPicker(
                    value: delivery?.pickUp?.address,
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
                spacing: 10,
                children: [
                  const Text(
                    'Delivery location',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 18,
                      height: 1.4,
                      letterSpacing: -0.001,
                    ),
                  ),
                  LocationPicker(
                    value: delivery?.dropOff.address,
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
              Column(
                spacing: 10,
                children: [
                  Text(
                    "Are you the recipient of the package or someone else?",
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          fontWeight: FontWeight.w500,
                          letterSpacing: -0.001,
                        ),
                  ),
                  Row(
                    spacing: 20,
                    children: [
                      Expanded(
                        child: GreyRadioButton(
                          text: "I'm the recipient",
                          value: 'recipient',
                          groupValue: selectedValue,
                          onChanged: (String? value) {
                            setState(() {
                              selectedValue = value;
                              _isRecipient = true;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: GreyRadioButton(
                          text: 'Someone else',
                          value: 'someone_else',
                          groupValue: selectedValue,
                          onChanged: (String? value) {
                            setState(() {
                              selectedValue = value;
                              _isRecipient = false;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Button(
                text: 'Next',
                onPressed: () {
                  FocusScope.of(context).requestFocus(FocusNode());
                  if (delivery?.pickUp == null ||
                      delivery?.pickUp?.address == '') {
                    return ToastService().show(
                      context: context,
                      message: 'Add a Pickup location',
                      type: ToastType.error,
                    );
                  }

                  if (delivery!.dropOff.address == '') {
                    return ToastService().show(
                      context: context,
                      message: 'Add a delivery location',
                      type: ToastType.error,
                    );
                  }

                  if (_formKey.currentState!.validate()) {
                    if (_isRecipient) {
                      setState(() {
                        _screen = Screen.packageInfo;
                      });
                    } else {
                      setState(() {
                        _screen = Screen.recipientInfo;
                      });
                    }
                  }
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
