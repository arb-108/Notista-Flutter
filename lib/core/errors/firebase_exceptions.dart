class MyFirebaseException implements Exception {
  final String code;

  MyFirebaseException(this.code);

  String get message {
    switch (code) {
      case 'unknown':
        return 'An unknown Firebase error occurred. Please try again.';
      case 'invalid-custom-token':
        return 'The custom token format is incorrect. Please check your custom token.';
      case 'custom-token-mismatch':
        return 'The custom token corresponds to a different audience.';
      case 'user-disabled':
        return 'The user account has been disabled.';
      case 'user-not-found':
        return 'No user found for the given email or UID.';
      case 'invalid-email':
        return 'The email address provided is invalid. Please enter a valid email.';
      case 'email-already-in-use':
        return 'The email address is already registered. Please use a different email.';
      case 'wrong-password':
        return 'Incorrect password. Please check your password and try again.';
      case 'weak-password':
        return 'The password is too weak. Please choose a stronger password.';
      case 'provider-already-linked':
        return 'The account is already linked with another provider.';
      case 'operation-not-allowed':
        return 'This operation is not allowed. Contact support for assistance.';
      case 'invalid-credential':
        return 'The supplied credential is malformed or has expired.';
      case 'invalid-verification-code':
        return 'Invalid verification code. Please enter a valid code.';
      case 'invalid-verification-id':
        return 'Invalid verification ID. Please request a new verification code.';
      case 'captcha-check-failed':
        return 'The reCAPTCHA response is invalid. Please try again.';
      case 'app-not-authorized':
        return 'The app is not authorized to use Firebase Authentication with the provided API key.';
      case 'keychain-error':
        return 'A keychain error occurred. Please check the keychain and try again.';
      case 'internal-error':
        return 'An internal authentication error occurred. Please try again later.';
      case 'invalid-app-credential':
        return 'The app credential is invalid. Please provide a valid app credential.';
      case 'user-mismatch':
        return 'The supplied credentials do not correspond to the previously signed-in user.';
      case 'requires-recent-login':
        return 'This operation is sensitive and requires recent authentication. Please log in again.';
      case 'quota-exceeded':
        return 'Quota exceeded. Please try again later.';
      case 'account-exists-with-different-credential':
        return 'An account already exists with the same email but different sign-in credentials.';
      case 'missing-iframe-start':
        return 'The email template is missing the iframe start tag.';
      case 'missing-iframe-end':
        return 'The email template is missing the iframe end tag.';
      case 'missing-iframe-dashboard':
        return 'The email template is missing the iframe dashboard attribute.';
      case 'auth-domain-config-required':
        return 'The authDomain configuration is required for the action code verification link.';
      case 'missing-app-credential':
        return 'The app credential is missing. Please provide valid app credentials.';
      case 'session-cookie-expired':
        return 'The Firebase session cookie has expired. Please sign in again.';
      case 'uid-already-exists':
        return 'The provided user ID is already in use by another user.';
      case 'web-storage-unsupported':
        return 'Web storage is not supported or is disabled.';
      case 'app-deleted':
        return 'This instance of FirebaseApp has been deleted.';
      case 'user-token-mismatch':
        return 'The provided user\'s token has a mismatch with the authenticated user\'s user ID.';
      case 'invalid-message-payload':
        return 'The email template verification message payload is invalid.';
      case 'invalid-sender':
        return 'The email template sender is invalid. Please verify the sender\'s email.';
      case 'invalid-recipient-email':
        return 'The recipient email address is invalid. Please provide a valid recipient email.';
      case 'missing-action-code':
        return 'The action code is missing. Please provide a valid action code.';
      case 'user-token-expired':
        return 'The user\'s token has expired, and authentication is required. Please sign in again.';
      case 'INVALID_LOGIN_CREDENTIALS':
        return 'Invalid login credentials.';
      case 'expired-action-code':
        return 'The action code has expired. Please request a new action code.';
      case 'invalid-action-code':
        return 'The action code is invalid. Please check the code and try again.';
      case 'credential-already-in-use':
        return 'This credential is already associated with a different user account.';
      case 'ABORTED':
        return 'The operation was aborted, typically due to a concurrency issue like transaction aborts.';
      case 'ALREADY_EXISTS':
        return 'Some document that we attempted to create already exists.';
      case 'CANCELLED':
        return 'The operation was cancelled (typically by the caller).';
      case 'DATA_LOSS':
        return 'Unrecoverable data loss or corruption has occurred.';
      case 'DEADLINE_EXCEEDED':
        return 'Deadline expired before operation could complete.';
      case 'FAILED_PRECONDITION':
        return 'Operation was rejected because the system is not in a state required for the operation\'s execution.';
      case 'INTERNAL':
        return 'An internal error occurred. Please try again later.';
      case 'INVALID_ARGUMENT':
        return 'Client specified an invalid argument.';
      case 'NOT_FOUND':
        return 'Some requested document was not found.';
      case 'OK':
        return 'The operation completed successfully.';
      case 'OUT_OF_RANGE':
        return 'Operation was attempted past the valid range.';
      case 'PERMISSION_DENIED':
        return 'The caller does not have permission to execute the specified operation.';
      case 'RESOURCE_EXHAUSTED':
        return 'Some resource has been exhausted, perhaps a per-user quota, or perhaps the entire file system is out of space.';
      case 'UNAUTHENTICATED':
        return 'The request does not have valid authentication credentials for the operation.';
      case 'UNAVAILABLE':
        return 'The service is currently unavailable. Please try again later.';
      case 'UNIMPLEMENTED':
        return 'Operation is not implemented or not supported/enabled.';
      case 'UNKNOWN':
        return 'An unknown error occurred. Please try again.';
      default:
        return 'An unexpected Firebase error occurred. Please try again.';
    }
  }

  @override
  String toString() {
    // TODO: implement toString
    return message;
  }
}
