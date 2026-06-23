import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:local_auth/local_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:thelivry_mobile_app/generated/auth/mutations.gql.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/graphql/client.dart';
import 'package:thelivry_mobile_app/graphql/error_control.dart';
import 'package:thelivry_mobile_app/layout/home.dart';
import 'package:thelivry_mobile_app/layout/partner.dart';
import 'package:thelivry_mobile_app/screens/auth/forgot_password.dart';
import 'package:thelivry_mobile_app/screens/auth/signup.dart';
import 'package:thelivry_mobile_app/services/biometric_auth_service.dart';
import 'package:thelivry_mobile_app/widgets/auth/google.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/input/input.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  static const route = '/auth/login';

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _biometricService = BiometricAuthService();
  String _email = '';
  String _password = '';
  String _error = '';
  bool _pword = true;
  bool _isLoading = false;
  bool _biometricAvailable = false;
  bool _biometricEnabled = false;
  String _biometricLabel = 'Biometric';
  Widget _biometricIcon = Icon(Icons.fingerprint); // <— added

  @override
  void initState() {
    super.initState();
    _checkBiometricAvailability();
  }

  Widget _iconForBiometricTypes(List<BiometricType> types) {
    if (types.contains(BiometricType.face)) {
      return HugeIcon(icon: HugeIcons.strokeRoundedFaceId);
    }
    if (types.contains(BiometricType.fingerprint)) {
      return Icon(Icons.fingerprint);
    }
    if (types.contains(BiometricType.strong)) return Icon(Icons.fingerprint);
    if (types.contains(BiometricType.weak)) return Icon(Icons.fingerprint);
    return Icon(Icons.fingerprint);
  }

  Future<void> _checkBiometricAvailability() async {
    final available = await _biometricService.isBiometricAvailable();
    final enabled = await _biometricService.isBiometricLoginEnabled();

    if (available) {
      final types = await _biometricService.getAvailableBiometrics();
      final label = _biometricService.getBiometricTypeLabel(types);

      if (mounted) {
        setState(() {
          _biometricAvailable = available;
          _biometricEnabled = enabled;
          _biometricLabel = label;
          _biometricIcon = _iconForBiometricTypes(types); // <— added
        });
      }
    }
  }

  Future<void> _loginWithBiometric() async {
    setState(() {
      _isLoading = true;
      _error = '';
    });

    final authenticated = await _biometricService.authenticate(
      reason: 'Authenticate to login to TheLivry',
    );

    if (!mounted) return;

    if (!authenticated) {
      setState(() {
        _isLoading = false;
      });
      return;
    }

    final credentials = await _biometricService.getStoredCredentials();

    if (!mounted) return;

    if (credentials == null) {
      setState(() {
        _isLoading = false;
        _error =
            'No stored credentials found. Please login with email and password.';
      });
      return;
    }

    await _performLogin(credentials['email']!, credentials['password']!);
  }

  Future<void> _performLogin(String email, String password) async {
    final res = await client.mutate$Login(
      Options$Mutation$Login(
        variables: Variables$Mutation$Login(
          loginInput: Input$LoginInput(
            email: email,
            password: password,
          ),
        ),
        context: Context.fromList([
          GqlErrorOptions(
            showToast: false,
            onError: (e) {
              if (!mounted) return;
              setState(() {
                _error = e.message;
              });
            },
          ),
        ]),
      ),
    );

    if (!mounted) return;

    setState(() {
      _isLoading = false;
    });

    if (!res.hasException) {
      final prefs = await SharedPreferences.getInstance();
      prefs.setBool('signedUp', true);
      prefs.setString('token', res.parsedData?.login.accessToken ?? '');
      prefs.setString('refresh', res.parsedData?.login.refreshToken ?? '');
      final partner = prefs.getBool('partnerMode') ?? false;

      if (mounted) {
        Navigator.of(context).pushNamedAndRemoveUntil(
          partner &&
                  res.parsedData!.login.roles.contains(Enum$UserRoles.Partner)
              ? PartnerHomeLayout.route
              : HomeLayout.route,
          (Route<dynamic> route) => false,
        );
      }
    }
  }

  Future<void> _promptEnableBiometric(String email, String password) async {
    if (!_biometricAvailable || _biometricEnabled) return;

    final enable = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      isDismissible: true,
      enableDrag: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (sheetContext) {
        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 12,
            bottom: MediaQuery.of(sheetContext).viewInsets.bottom + 16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Grab handle
              Container(
                width: 36,
                height: 4,
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: Theme.of(sheetContext).dividerColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Enable $_biometricLabel Login',
                      style: Theme.of(sheetContext).textTheme.titleMedium,
                    ),
                  ),
                  IconButton(
                    tooltip: 'Close',
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(sheetContext).pop(false),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                'Use $_biometricLabel for quick login next time.\n\n'
                'Note: Your credentials will be stored on this device.',
                style: Theme.of(sheetContext).textTheme.bodyMedium,
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(sheetContext).pop(false),
                      child: const Text('Not now'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.of(sheetContext).pop(true),
                      child: Text('Enable $_biometricLabel'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );

    if (!mounted) return;

    if (enable == true) {
      final authenticated = await _biometricService.authenticate(
        reason: 'Authenticate to enable $_biometricLabel login',
      );

      if (!mounted) return;

      if (authenticated) {
        await _biometricService.enableBiometricLogin(email, password);
        if (!mounted) return;
        setState(() {
          _biometricEnabled = true;
        });
      }
    }
  }

  void _login() async {
    FocusScope.of(context).requestFocus(FocusNode());
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      setState(() {
        _isLoading = true;
        _error = '';
      });

      await _performLogin(_email, _password);

      // Prompt to enable biometric after successful login
      if (_error.isEmpty && mounted) {
        await _promptEnableBiometric(_email, _password);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // bool isIOS = Theme.of(context).platform == TargetPlatform.iOS;

    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(size: 24),
      ),
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(FocusNode());
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(
            left: 15,
            right: 15,
            top: 10,
            bottom: 50,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/icons/icon-144.png',
                    width: 60,
                    height: 60,
                  ),
                ],
              ),
              const SizedBox(height: 50),
              Text(
                'Welcome Back',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 5),
              Text(
                'Welcome back! Please enter your details.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 40),

              Form(
                key: _formKey,
                child: Column(
                  spacing: 20,
                  children: [
                    Input(
                      prefixIcon: const Icon(
                        Icons.mail,
                        size: 14,
                      ),
                      hintText: 'Enter your Email',
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null ||
                            value.isEmpty ||
                            value.trim().length <= 1) {
                          return 'Required';
                        }
                        return null;
                      },
                      onSaved: (value) {
                        _email = value!;
                      },
                    ),
                    Column(
                      spacing: 5,
                      children: [
                        Input(
                          obscureText: _pword,
                          prefixIcon: Icon(
                            Icons.lock,
                            size: 14,
                          ),
                          keyboardType: TextInputType.visiblePassword,
                          textInputAction: TextInputAction.done,
                          suffixIcon: IconButton(
                            icon: Icon(
                              _pword ? Icons.visibility : Icons.visibility_off,
                              size: 14,
                            ),
                            onPressed: () {
                              setState(() {
                                _pword = !_pword;
                              });
                            },
                          ),
                          hintText: 'Password',
                          validator: (value) {
                            if (value == null ||
                                value.isEmpty ||
                                value.trim().length <= 1) {
                              return 'Required';
                            }
                            return null;
                          },
                          onSaved: (value) {
                            _password = value!;
                          },
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text.rich(
                              style: Theme.of(context).textTheme.bodyMedium,
                              TextSpan(
                                text: 'Forgot Password',
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Navigator.of(
                                      context,
                                    ).pushNamed(
                                      ForgotPasswordScreen.route,
                                    );
                                  },
                                style: TextStyle(
                                  color:
                                      Theme.of(context).colorScheme.secondary,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    if (_error.isNotEmpty)
                      Container(
                        padding: EdgeInsets.all(15),
                        color: Color(0xFFFFE5D6),
                        width: double.infinity,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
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
                        ),
                      ),
                    SizedBox(
                      child: Row(
                        spacing: 3,
                        children: [
                          Expanded(
                            flex: 3,
                            child: Button(
                              text: 'Login',
                              loading: _isLoading,
                              onPressed: _login,
                            ),
                          ),
                          if (_biometricAvailable && _biometricEnabled)
                            Container(
                              height: 52,
                              width: 52,
                              decoration: BoxDecoration(
                                color: Theme.of(context).colorScheme.primary,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: IconButton(
                                color: Colors.white,
                                onPressed:
                                    _isLoading ? null : _loginWithBiometric,
                                icon: _isLoading
                                    ? SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: Colors.white,
                                        ),
                                      )
                                    : _biometricIcon,
                                tooltip: '$_biometricLabel login',
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'OR',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: const Color(0xFFCBCDCB),
                    ),
              ),
              const SizedBox(height: 20),
              const GoogleAuth(),
              const SizedBox(height: 20),
              // if (isIOS) ...[
              //   const AppleAuth(),
              //   const SizedBox(height: 20),
              // ],
              Text.rich(
                style: Theme.of(context).textTheme.bodyMedium,
                TextSpan(
                  text: 'New to Thelivry? ',
                  children: [
                    TextSpan(
                      text: 'Sign up',
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Navigator.of(
                            context,
                          ).pushNamed(
                            SignUpScreen.route,
                          );
                        },
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.secondary,
                        fontWeight: FontWeight.w500,
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
