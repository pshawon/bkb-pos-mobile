class ApiEndpoints {

  // Base URL
  // static const String baseUrl = 'http://10.0.31.234:5098';

  static const String baseUrl = 'http://202.168.250.137:2525';

  // Auth endpoints
  static const String login = '/api/pos/validateUser';
  static const String logout = '/api/pos/logout';

  // Collection Info
  static const String postCollectionInfo = '/api/Pos/PostCollectionInfo';
  static const String collectionInfoByUser = '/api/Pos/CollectionInfoByUser';

  // Summary
  static const String dailyTransactionSummary = '/api/Pos/DailyTransactionSummary';

  //refresh
  static const String refreshToken = '/api/pos/refresh';
}
