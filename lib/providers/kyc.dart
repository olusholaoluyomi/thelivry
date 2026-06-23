import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thelivry_mobile_app/generated/kyc/queries.gql.dart';
import 'package:thelivry_mobile_app/graphql/client.dart';

class KycNotifier extends Notifier<List<Query$GetAllUserKyc$getAllUserKyc>?> {
  @override
  List<Query$GetAllUserKyc$getAllUserKyc>? build() {
    // Defer loading to after build to avoid setState during build.
    Future.microtask(loadKYC);
    return null;
  }

  void set(List<Query$GetAllUserKyc$getAllUserKyc> kyc) {
    state = kyc;
  }

  void clear() {
    state = null;
  }

  Future<void> loadKYC() async {
    final res = await client.query$GetAllUserKyc();
    final data = res.parsedData;

    if (!res.hasException && data != null) {
      set(data.getAllUserKyc);
    } else if (res.hasException) {
      clear();
    }
  }
}

final kycProvider =
    NotifierProvider<KycNotifier, List<Query$GetAllUserKyc$getAllUserKyc>?>(
        KycNotifier.new);
