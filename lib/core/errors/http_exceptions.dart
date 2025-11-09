class MyHttpException implements Exception {
  final int statusCode;

  MyHttpException(this.statusCode);

  String get message {
    switch (statusCode) {
      case 400:
        return 'Bad Request. The server could not understand the request.';
      case 401:
        return 'Unauthorized. Please log in and try again.';
      case 403:
        return 'Forbidden. You do not have permission to access this resource.';
      case 404:
        return 'Resource not found. Please check the URL.';
      case 408:
        return 'Request Timeout. The server took too long to respond.';
      case 409:
        return 'Conflict. The request could not be completed due to a conflict.';
      case 422:
        return 'Unprocessable Entity. Please check your input.';
      case 429:
        return 'Too Many Requests. You have hit the rate limit.';
      case 500:
        return 'Internal Server Error. Please try again later.';
      case 502:
        return 'Bad Gateway. Server received an invalid response.';
      case 503:
        return 'Service Unavailable. Please try again later.';
      case 504:
        return 'Gateway Timeout. The server didn’t respond in time.';
      default:
        return 'Unexpected HTTP error: $statusCode';
    }
  }

  @override
  String toString() => message;
}
