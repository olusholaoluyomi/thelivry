import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:thelivry_mobile_app/graphql/client.dart';
import 'package:thelivry_mobile_app/graphql/error_control.dart';
import 'package:thelivry_mobile_app/graphql/auth/index.dart';
import 'package:thelivry_mobile_app/providers/chat.dart';
// import 'package:thelivry_mobile_app/providers/shared_prefs.dart';
import 'package:thelivry_mobile_app/route.dart';
import 'package:thelivry_mobile_app/theme.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';
import 'package:thelivry_mobile_app/widgets/toast/toast.dart';
import 'package:thelivry_mobile_app/validator/auth_validator.dart';
import 'package:thelivry_mobile_app/navigation.dart';

// Remove the old navigatorKey declaration here (it now lives in navigation.dart)
// final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  String token = const String.fromEnvironment("ACCESS_TOKEN");
  MapboxOptions.setAccessToken(token);

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  final prefs = await SharedPreferences.getInstance();
  final signedUp = prefs.getBool('signedUp') ?? false;
  final partner = prefs.getBool('partnerMode') ?? false;
  final refreshExp = await isTokenExpired('refresh');

  // Route ErrorLink to your custom ToastService
  setGqlToastHandler((message, {isNetwork = false, String? code}) {
    final ctx = navigatorKey.currentContext;
    if (ctx == null) return;
    ToastService().show(
      context: ctx,
      message: message,
      type: isNetwork ? ToastType.warning : ToastType.error,
    );
  });

  String route;
  if (partner) {
    route = '/auth/login';
  } else {
    if (signedUp) {
      if (refreshExp) {
        route = '/auth/login';
      } else {
        route = '/home';
      }
    } else {
      route = '/getting-started';
    }
  }

  runApp(ProviderScope(
    // overrides: [sharedPrefsProvider.overrideWithValue(prefs)],
    child: App(route: route),
  ));
}

class App extends ConsumerWidget {
  const App({super.key, required this.route});

  final String route;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(chatBootstrapProvider);

    return GraphQLProvider(
      client: ValueNotifier(client),
      child: MaterialApp(
        navigatorKey: navigatorKey, // keep using the global key
        title: 'TheLivry',
        theme: appTheme,
        initialRoute: route,
        routes: routes,
        debugShowCheckedModeBanner: false,
        builder: (context, child) => AuthValidator(child: child),
      ),
    );
  }
}
