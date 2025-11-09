class MyNetworkException implements Exception {
  final String message;

  MyNetworkException([this.message = "No internet connection."]);

  @override
  String toString() => message;
}

class MyTimeoutHttpException implements Exception {
  final String message;

  MyTimeoutHttpException([this.message = "The request timed out."]);

  @override
  String toString() => message;
}
