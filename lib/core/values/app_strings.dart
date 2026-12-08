abstract class AppStrings {
  static const String appName = 'Shopy';

  //auth
  static const String login = 'Login';
  static const String signUp = 'Sign Up';
  static const String welcomeBack = 'Welcome Back!';
  static const String loginSubtitle = 'Login to continue your shopping';
  static const String username = 'Username';
  static const String emailAddress = 'Email Address';
  static const String password = 'Password';
  static const String forgotPassword = 'Forgot Password?';
  static const String loginSuccess = 'Login successful!';
  static const String dontHaveAccount = "Don't have an account? ";
  static const String createAccount = 'Create Account';
  static const String signUpSubtitle = 'Sign up to get started';
  static const String fullName = 'Full Name';
  static const String name = 'Name';
  static const String signUpSuccess = 'Sign Up Successful! Please log in.';
  static const String alreadyHaveAccount = 'Already have an account? ';
  static const String noToken = 'noToken';
  static const String authorization = 'Authorization';
  static const String bearer = 'Bearer';
  static const String token = 'token';
  static const String refreshToken = 'refreshToken';

  //splash
  static const String splashSubtitle = 'Your Ultimate E-Commerce App';

  //storage errors
  static const String storeCacheExceptionMessage =
      'failed to store data locally, please try again later';
  static const String getCacheExceptionMessage =
      'failed to get data locally, please try again later';
  static const String cacheStorageError = "Storage Error";

  //server failure messages
  static const String errorMessage =
      'Something went wrong, please try again later';
  static const String serverConnTimeout = 'Connection timeout with API server';
  static const String serverSendTimeout = 'Send timeout with API server';
  static const String serverRecTimeout = 'Receive timeout with API server';
  static const String serverCertError = 'Bad certificate with API server';
  static const String serverCancel = 'Request to API server was cancelled';
  static const String serverConnError = 'There is Connection Error';
  static const String serverNoInternet = 'No Internet Connection';
  static const String serverInvalidCreds = 'Invalid email or password';
  static const String serverNotFound =
      'Opps there was an error, please try again';
  static const String serverInternalError =
      'Internal server error, please try again later';
  static const String serverDefaultError =
      'Opps there was an error, please try again';
  static const String userIdNotFound = 'User not found, please login again';

  // home
  static const String explore = 'Explore';
  static const String bestTrendyCollection = 'Best trendy collection!';
  static const String searchClothes = 'Search clothes...';
  static const String noProductsFound = 'No products found';
  static const String noCategoriesFound = 'No categories found';
  static const String retry = 'Retry';
  static const String all = 'All';
  static const String addedToCart = 'added to cart';
  static const String sortBy = 'Sort By';
  static const String defaultSort = 'Default';
  static const String priceLowToHigh = 'Price: Low to High';
  static const String priceHighToLow = 'Price: High to Low';
  static const String topRated = 'Top Rated';
  static const String nameAZ = 'Name: A to Z';

  // navigation
  static const String home = 'Home';
  static const String cart = 'Cart';
  static const String profile = 'Profile';

  // cart
  static const String myCart = 'My Cart';
  static const String clearCart = 'Clear Cart';
  static const String emptyCartTitle = 'Your Cart is Empty';
  static const String emptyCartSubtitle =
      "Looks like you haven't added any items to your cart yet.";
  static const String subtotal = 'Subtotal:';
  static const String tax = 'Tax (10%):';
  static const String total = 'Total:';
  static const String checkout = 'Checkout';
  static const String processingCheckout = 'Processing checkout for ';
  static const String clearCartConfirmation =
      'Are you sure you want to remove all items from your cart?';
  static const String cancel = 'Cancel';
  static const String clear = 'Clear';
  static const String sizeLabel = 'Size: ';
  static const String itemRemovedFromCart = 'Item removed from cart';
  static const String cartCleared = 'Cart cleared';

  // details
  static const String oneSize = 'One Size';
  static const String failedToLoadProductDetails =
      'Failed to load product details.';
  static const String productNumberPrefix = 'Product #';
  static const String productNotFound = 'Product not found';
  static const String tryAgain = 'Try Again';
  static const String description = 'Description';
  static const String selectColor = 'Select Color';
  static const String selectSize = 'Select Size';
  static const String addToCart = 'Add to Cart';
  static const String inStock = 'In Stock';
  static const String outOfStock = 'Out of Stock';
  static const String off = 'OFF';
  static const String reviews = 'Reviews';
  static const String noReviewsYet = 'No reviews yet';

  // wishlist
  static const String addedToWishlist = 'Added to wishlist';
  static const String removedFromWishlist = 'Removed from wishlist';
  static const String wishlistCleared = 'Wishlist cleared';
  static const String clearWishlist = 'Clear Wishlist';
  static const String clearWishlistConfirmation =
      'Are you sure you want to remove all items from your wishlist?';
  static const String emptyWishlistTitle = 'Your Wishlist is Empty';
  static const String emptyWishlistSubtitle =
      'Tap the heart icon on any product to save it here for later.';

  // profile
  static const String myOrders = 'My Orders';
  static const String wishlist = 'Wishlist';
  static const String shippingAddresses = 'Shipping Addresses';
  static const String paymentMethods = 'Payment Methods';
  static const String settings = 'Settings';
  static const String logout = 'Logout';

  // routing
  static const String pageNotFound = 'Page Not Found';
  static const String noRouteDefined = 'No route defined for ';
  static const String goHome = 'Go Home';
}
