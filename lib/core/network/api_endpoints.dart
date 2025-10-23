/// API Endpoints - Centralized API URL management
/// Memudahkan maintenance dan perubahan endpoint
class ApiEndpoints {
  // Private constructor to prevent instantiation
  ApiEndpoints._();

  // Base URLs
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  // Alternative base URLs for different environments
  static const String devBaseUrl = 'https://jsonplaceholder.typicode.com';
  static const String stagingBaseUrl = 'https://jsonplaceholder.typicode.com';
  static const String prodBaseUrl = 'https://jsonplaceholder.typicode.com';

  // User Endpoints
  static const String users = '/users';
  static String userById(int id) => '/users/$id';
  static const String usersCreate = '/users';
  static String usersUpdate(int id) => '/users/$id';
  static String usersDelete(int id) => '/users/$id';

  // Post Endpoints
  static const String posts = '/posts';
  static String postById(int id) => '/posts/$id';
  static String postsByUser(int userId) => '/posts?userId=$userId';
  static const String postsCreate = '/posts';
  static String postsUpdate(int id) => '/posts/$id';
  static String postsDelete(int id) => '/posts/$id';

  // Comment Endpoints
  static const String comments = '/comments';
  static String commentById(int id) => '/comments/$id';
  static String commentsByPost(int postId) => '/comments?postId=$postId';

  // Album Endpoints
  static const String albums = '/albums';
  static String albumById(int id) => '/albums/$id';
  static String albumsByUser(int userId) => '/albums?userId=$userId';

  // Photo Endpoints
  static const String photos = '/photos';
  static String photoById(int id) => '/photos/$id';
  static String photosByAlbum(int albumId) => '/photos?albumId=$albumId';

  // Todo Endpoints
  static const String todos = '/todos';
  static String todoById(int id) => '/todos/$id';
  static String todosByUser(int userId) => '/todos?userId=$userId';
}
