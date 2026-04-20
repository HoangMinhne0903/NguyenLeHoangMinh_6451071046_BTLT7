
class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  static const String usersEndpoint = '/users';

  static String get usersUrl => '$baseUrl$usersEndpoint';

  static const int timeoutSeconds = 15;
}