import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';

class DeliveryNotifier extends Notifier<Input$CreateDeliveryInput?> {
  @override
  Input$CreateDeliveryInput? build() => null;

  void set(Input$CreateDeliveryInput delivery) {
    state = delivery;
  }

  void clear() {
    state = null;
  }
}

final deliveryProvider =
    NotifierProvider<DeliveryNotifier, Input$CreateDeliveryInput?>(
  DeliveryNotifier.new,
);
