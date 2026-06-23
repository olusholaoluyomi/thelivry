import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thelivry_mobile_app/generated/auth/mutations.gql.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/generated/auth/queries.gql.dart';
import 'package:thelivry_mobile_app/graphql/client.dart';
import 'package:thelivry_mobile_app/providers/home.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/input/input.dart';
import 'package:thelivry_mobile_app/widgets/toast/toast.dart';

class UpdateName extends ConsumerStatefulWidget {
  const UpdateName({super.key, this.user});

  final Query$GetMe$getMe? user;

  @override
  ConsumerState<UpdateName> createState() => _UpdateNameState();
}

class _UpdateNameState extends ConsumerState<UpdateName> {
  final _formKey = GlobalKey<FormState>();
  String _firstName = '';
  String _lastName = '';
  bool _isLoading = false;

  void _updateNames() async {
    FocusScope.of(context).requestFocus(FocusNode());
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      setState(() => _isLoading = true);
      final res = await client.mutate$UpdateMe(
        Options$Mutation$UpdateMe(
          variables: Variables$Mutation$UpdateMe(
            updateUserInput: Input$UpdateUserInput(
              firstName: _firstName,
              lastName: _lastName,
            ),
          ),
        ),
      );

      setState(() => _isLoading = false);
      if (!res.hasException) {
        if (mounted) {
          Navigator.pop(context);
          ToastService().show(
            context: context,
            message: 'Names Updated',
            type: ToastType.success,
          );

          final userJS = widget.user!.copyWith(
            firstName: _firstName,
            lastName: _lastName,
          );
          ref.read(userProvider.notifier).set(userJS);
        }
      }

      // else {
      //   if (mounted) {
      //     ToastService().show(
      //       context: context,
      //       message: res.error ?? '',
      //       type: ToastType.error,
      //     );
      //   }
      // }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 350,
      padding: EdgeInsets.symmetric(
        horizontal: 16,
      ),
      child: Column(
        spacing: 10,
        children: [
          Column(
            spacing: 12,
            children: [
              Text(
                "Update Names",
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ],
          ),
          const SizedBox(height: 5),
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 10,
              children: [
                Text(
                  'First Name',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                Input(
                  prefixIcon: Icon(
                    Icons.person,
                    size: 20,
                  ),
                  initialValue: widget.user!.firstName,
                  hintText: 'Enter First Name',
                  // labelText: 'Enter First Name',
                  validator: (value) {
                    if (value == null ||
                        value.isEmpty ||
                        value.trim().length <= 1) {
                      return 'Required';
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _firstName = value!;
                  },
                ),
                const SizedBox(height: 1),
                Text(
                  'Last Name',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                Input(
                  prefixIcon: Icon(
                    Icons.person,
                    size: 20,
                  ),
                  initialValue: widget.user!.lastName,
                  hintText: 'Enter Last Name',
                  validator: (value) {
                    if (value == null ||
                        value.isEmpty ||
                        value.trim().length <= 1) {
                      return 'Required';
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _lastName = value!;
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 5),
          Button(
            text: "update",
            onPressed: _updateNames,
            loading: _isLoading,
            disabled: _isLoading,
          )
        ],
      ),
    );
  }
}
