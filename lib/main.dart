import 'package:demo_ecommerce/config/di/di.dart';
import 'package:demo_ecommerce/core/routes/app_routers.dart';
import 'package:demo_ecommerce/core/theme/theme.dart';
import 'package:demo_ecommerce/core/values/app_strings.dart';
import 'package:demo_ecommerce/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:demo_ecommerce/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:demo_ecommerce/features/wishlist/presentation/cubit/wishlist_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => getIt<CartCubit>()..getCart()),
        BlocProvider(create: (context) => getIt<ProfileCubit>()),
        BlocProvider(
          create: (context) => getIt<WishlistCubit>()..getWishlist(),
        ),
      ],
      child: MaterialApp.router(
        title: AppStrings.appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        routerConfig: AppRouters.router,
      ),
    );
  }
}
