class AppRoutes {
  static const String splashScreen = '/';
  static const String mainNavigationScreen = '/main-navigation';
  static const String signInScreen = '/sign-in';
  static const String signUpScreen = '/sign-up';
  static const String productDetails = '/product/:id';
  static const String wishlistScreen = '/wishlist';

  static String productDetailsPath(String id) => '/product/$id';
}
