
abstract class ApiEndpoints {
  ApiEndpoints._();

  static const String baseUrl = 'https://dummyjson.com';

  // Auth
  static const String login = '$baseUrl/auth/login';
  static const String signUp = '$baseUrl/users/add';
  static const String currentUser = '$baseUrl/auth/me';
  static const String refreshToken = '$baseUrl/auth/refresh';

  // Home - Categories
  static const String categories = '$baseUrl/products/categories';
  static const String categoryList = '$baseUrl/products/category-list';

  static String categoryProducts(String category) =>
      '$baseUrl/products/category/$category';

  // Products
  static const String products = '$baseUrl/products';

  static String productDetails(int productId) =>
      '$products/$productId';

  static const String searchProducts = '$products/search';

  // Users
  static const String users = '$baseUrl/users';

  static String userDetails(int userId) =>
      '$users/$userId';

  static String updateUser(int userId) =>
      '$users/$userId';

  // Carts
  static const String carts = '$baseUrl/carts';
  static const String addCart = '$carts/add';

  static String userCart(int userId) =>
      '$carts/user/$userId';

  static String updateCart(int cartId) =>
      '$carts/$cartId';

  static String deleteCart(int cartId) =>
      '$carts/$cartId';
}
