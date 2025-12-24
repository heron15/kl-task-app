class Configurations {
  static final String baseUrl = "https://jsonplaceholder.typicode.com";
  static const Duration connectionTimeOut = Duration(seconds: 30);
  static const Duration sendTimeOut = Duration(seconds: 30);
  static const Duration receiveTimeOut = Duration(seconds: 30);

  // API Url
  static String getUsers = '/users';
}
