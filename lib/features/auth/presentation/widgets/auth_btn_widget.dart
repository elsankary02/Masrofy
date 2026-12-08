import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/named_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/constants/locale_keys.g.dart';
import '../../../../core/utils/extensions/extensions.dart';
import '../../../../core/widgets/custom_btn.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';

class AuthBtnWidget extends StatelessWidget {
  const AuthBtnWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) {
        if (state.status == AuthStatus.authenticated) {
          context.go(NamedRoutes.main);
        } else if (state.status == AuthStatus.error) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(
                  state.errorMessage ?? LocaleKeys.error_general.tr(),
                ),
                behavior: SnackBarBehavior.floating,
              ),
            );
        }
      },
      builder: (context, state) {
        return CustomBtn(
          text: LocaleKeys.get_started.tr(),
          icon: const Icon(
            Icons.arrow_forward_rounded,
            size: 20,
            color: AppColors.primary,
          ),
          variant: ButtonVariant.outlined,
          style: context.textTheme.titleMedium,
          isLoading: state.status == AuthStatus.loading,
          onPressed: () {
            context.read<AuthCubit>().loginLocal();
          },
        );
      },
    );
  }
}
