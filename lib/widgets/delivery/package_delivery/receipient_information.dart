import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/providers/delivery.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/input/input.dart';

class PackageReceipientInformation extends ConsumerStatefulWidget {
  const PackageReceipientInformation({super.key, this.onPressed, this.onClose});
  final void Function()? onPressed;
  final void Function()? onClose;

  @override
  ConsumerState<PackageReceipientInformation> createState() =>
      _PackageReceipientInformationState();
}

class _PackageReceipientInformationState
    extends ConsumerState<PackageReceipientInformation> {
  final _formKey = GlobalKey<FormState>();
  String _name = '';
  String _phone = '';

  @override
  Widget build(BuildContext context) {
    final delivery = ref.watch(deliveryProvider);
    final setDelivery = ref.watch(deliveryProvider.notifier);

    return Column(
      spacing: 30,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                "Receipient Information",
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 20,
                  height: 1.2,
                  letterSpacing: -0.002,
                ),
              ),
            ),
            GestureDetector(
              onTap: widget.onClose,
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
                spacing: 5,
                children: [
                  Text(
                    'Recipient name',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 18,
                      height: 1.4,
                      letterSpacing: -0.001,
                    ),
                  ),
                  Input(
                    hintText: 'Type name of receipient',
                    initialValue: delivery?.recipient?.name,
                    onSaved: (value) {
                      _name = value!;
                    },
                    validator: (value) {
                      if (value == null ||
                          value.isEmpty ||
                          value.trim().length <= 1) {
                        return 'Required';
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
                      fontSize: 18,
                      height: 1.4,
                      letterSpacing: -0.001,
                    ),
                  ),
                  Input(
                    hintText: '081200000000',
                    initialValue: delivery?.recipient?.phoneNumber,
                    keyboardType: TextInputType.phone,
                    onSaved: (value) {
                      _phone = value!;
                    },
                    validator: (value) {
                      if (value == null ||
                          value.isEmpty ||
                          value.trim().length <= 1) {
                        return 'Required';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
        Button(
          text: 'Next',
          onPressed: () {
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
              widget.onPressed?.call();
            }
          },
        )
      ],
    );
  }
}
