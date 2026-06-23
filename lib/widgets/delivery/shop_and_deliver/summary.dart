import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thelivry_mobile_app/generated/delivery/mutations.gql.dart';
import 'package:thelivry_mobile_app/graphql/client.dart';
import 'package:thelivry_mobile_app/providers/delivery.dart';
import 'package:thelivry_mobile_app/screens/user/delivery/ongoing.dart';
import 'package:thelivry_mobile_app/widgets/appbar/appbar_wt.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/delivery/content_card.dart';

import 'package:thelivry_mobile_app/widgets/delivery/shop_and_deliver/stop_card.dart';
import 'package:thelivry_mobile_app/widgets/delivery/shop_and_deliver/stop_details_card.dart';
import 'package:thelivry_mobile_app/widgets/delivery/shop_and_deliver/stop_tile.dart';

class Summary extends ConsumerStatefulWidget {
  const Summary({super.key});

  @override
  ConsumerState<Summary> createState() => _SummaryState();
}

class _SummaryState extends ConsumerState<Summary> {
  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    final delivery = ref.watch(deliveryProvider);

    return Scaffold(
      appBar: AppBarWithTitle(
        title: "Confirm shopping details",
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
            spacing: 20,
            children: [
              Column(
                spacing: 16,
                children: [
                  ...delivery!.stops!.asMap().entries.map((el) {
                    return StopTile(
                      number: el.key + 1,
                      location: "Stop ${el.key + 1}",
                      address: el.value.location.address,
                      onEdit: () {},
                    );
                  }),
                  StopTile(
                    isFinal: true,
                    number: 4,
                    location: "Delivery Location",
                    address: delivery.dropOff.address,
                  ),
                ],
              ),
              if (delivery.recipient != null)
                Column(
                  spacing: 10,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Receipient details',
                      style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                          color: Color(0xFF7D827D),
                          height: 1.4,
                          letterSpacing: -0.001),
                    ),
                    ContactCard(
                      name: delivery.recipient?.name ?? '',
                      phone: delivery.recipient?.phoneNumber ?? '',
                    ),
                  ],
                ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 10,
                children: [
                  Text(
                    'Items description',
                    style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        color: Color(0xFF7D827D),
                        height: 1.4,
                        letterSpacing: -0.001),
                  ),
                  ...delivery.stops!.map((el) {
                    return StopDetailsCard(
                      stopTitle: el.location.address,
                      items: el.items.map((item) {
                        return "${item.quantity.toStringAsFixed(0)} ${item.name}";
                      }).toList(),
                      additionalNote: el.instruction,
                    );
                  }),
                ],
              ),
              Button(
                text: 'Book delivery',
                loading: _loading,
                disabled: _loading,
                onPressed: () async {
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
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
