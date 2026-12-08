import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/values/app_strings.dart';
import '../cubit/profile_cubit.dart';
import '../cubit/profile_state.dart';
import '../widgets/profile_menu_item.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: BlocConsumer<ProfileCubit, ProfileState>(
          listener: (context, state) {
            if (state.logoutState.data == true) {
              context.go(AppRoutes.signInScreen);
            } else if (state.logoutState.errorMessage != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.logoutState.errorMessage!),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          builder: (context, state) {
            final user = state.userState.data;
            final isLoading = state.userState.isLoading && user == null;
            final hasError = state.userState.errorMessage != null && user == null;
            final imageUrl = user?.image;

            return Column(
              children: [
                const SizedBox(height: 24),
                const Text(
                  AppStrings.profile,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 32),
                if (isLoading)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 48),
                    child: CircularProgressIndicator(color: AppTheme.primary),
                  )
                else if (hasError)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 24,
                    ),
                    child: Column(
                      children: [
                        Text(
                          state.userState.errorMessage!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.red),
                        ),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: () =>
                              context.read<ProfileCubit>().getCurrentUser(),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.primary,
                            foregroundColor: Colors.white,
                          ),
                          child: const Text(AppStrings.retry),
                        ),
                      ],
                    ),
                  )
                else ...[
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: CircleAvatar(
                          radius: 56,
                          backgroundImage:
                              imageUrl != null && imageUrl.isNotEmpty
                                  ? NetworkImage(imageUrl)
                                  : null,
                          backgroundColor:
                              AppTheme.primary.withValues(alpha: 0.1),
                          child: imageUrl == null || imageUrl.isEmpty
                              ? const Icon(
                                  Icons.person,
                                  size: 48,
                                  color: AppTheme.primary,
                                )
                              : null,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(
                          color: AppTheme.primary,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.edit,
                          size: 16,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    user?.fullName ?? '',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    user?.email ?? '',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
                const SizedBox(height: 32),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    children: [
                      ProfileMenuItem(
                        icon: Icons.shopping_bag_outlined,
                        title: AppStrings.myOrders,
                        onTap: () {},
                      ),
                      ProfileMenuItem(
                        icon: Icons.favorite_border,
                        title: AppStrings.wishlist,
                        onTap: () => context.push(AppRoutes.wishlistScreen),
                      ),
                      ProfileMenuItem(
                        icon: Icons.location_on_outlined,
                        title: AppStrings.shippingAddresses,
                        onTap: () {},
                      ),
                      ProfileMenuItem(
                        icon: Icons.payment_outlined,
                        title: AppStrings.paymentMethods,
                        onTap: () {},
                      ),
                      ProfileMenuItem(
                        icon: Icons.settings_outlined,
                        title: AppStrings.settings,
                        onTap: () {},
                      ),
                      const SizedBox(height: 16),
                      ProfileMenuItem(
                        icon: Icons.logout,
                        title: AppStrings.logout,
                        isDestructive: true,
                        onTap: () => context.read<ProfileCubit>().logout(),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
