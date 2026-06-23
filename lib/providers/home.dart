import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thelivry_mobile_app/generated/auth/queries.gql.dart';
import 'package:thelivry_mobile_app/graphql/auth/index.dart';

class SelectedIndexNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void set(int value) => state = value;
}

final selectedIndexProvider =
    NotifierProvider<SelectedIndexNotifier, int>(SelectedIndexNotifier.new);

class SelectedDeliveryTabNotifier extends Notifier<bool> {
  @override
  bool build() => true;

  void set(bool value) => state = value;
}

final selectedDeliveryTabProvider =
    NotifierProvider<SelectedDeliveryTabNotifier, bool>(
        SelectedDeliveryTabNotifier.new);

class UserNotifier extends Notifier<Query$GetMe$getMe?> {
  @override
  Query$GetMe$getMe? build() {
    // Trigger initial load after build to avoid bad state during initialization
    Future.microtask(loadUser);
    return null;
  }

  void set(Query$GetMe$getMe user) {
    state = user;
  }

  void clear() {
    state = null;
  }

  Future<void> loadUser() async {
    final data = await useUserHandler();
    if (data != null) {
      data['id'] = data['sub'];
      data['__typename'] = 'User';
      data.remove('iat');
      data.remove('exp');
      data.remove('sub');
      final user = Query$GetMe$getMe.fromJson(data);
      set(user);
    }
  }
}

final userProvider =
    NotifierProvider<UserNotifier, Query$GetMe$getMe?>(UserNotifier.new);
