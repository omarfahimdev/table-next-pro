import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';

import '../l10n/app_l10n.dart';

/// Base type for every error that crosses the data → presentation boundary.
///
/// Repositories translate infrastructure errors (Firebase, platform) into
/// one of these so the UI can render a friendly, consistent message. When no
/// explicit [message] is given, the localized [defaultMessage] is used.
sealed class AppException implements Exception {
  const AppException(String? message, {this.cause, this.stackTrace})
    : _message = message;

  final String? _message;
  final Object? cause;
  final StackTrace? stackTrace;

  /// Localized fallback shown when no specific message was supplied.
  String get defaultMessage;

  String get message => _message ?? defaultMessage;

  @override
  String toString() => '$runtimeType: $message';
}

final class NetworkException extends AppException {
  const NetworkException([super.message]);

  @override
  String get defaultMessage => appL10n.youAppearToBeOfflineChanges;
}

final class NotFoundException extends AppException {
  const NotFoundException([super.message]);

  @override
  String get defaultMessage => appL10n.theRequestedRecordWasNotFound;
}

final class PermissionDeniedException extends AppException {
  const PermissionDeniedException([super.message]);

  @override
  String get defaultMessage => appL10n.youDoNotHavePermissionTo;
}

final class ValidationException extends AppException {
  const ValidationException(String super.message);

  @override
  String get defaultMessage => appL10n.somethingWentWrongPleaseTryAgain;
}

final class ConflictException extends AppException {
  const ConflictException(String super.message);

  @override
  String get defaultMessage => appL10n.somethingWentWrongPleaseTryAgain;
}

final class AuthenticationException extends AppException {
  const AuthenticationException([super.message]);

  @override
  String get defaultMessage => appL10n.invalidCredentials;
}

final class UnknownException extends AppException {
  const UnknownException([
    super.message,
    Object? cause,
    StackTrace? stackTrace,
  ]) : super(cause: cause, stackTrace: stackTrace);

  @override
  String get defaultMessage => appL10n.somethingWentWrongPleaseTryAgain;
}

/// Maps any thrown object into an [AppException].
AppException mapToAppException(Object error, [StackTrace? stackTrace]) {
  if (error is AppException) return error;
  if (error is FirebaseException) {
    switch (error.code) {
      case 'unavailable':
      case 'deadline-exceeded':
        return const NetworkException();
      case 'permission-denied':
      case 'unauthenticated':
        return const PermissionDeniedException();
      case 'not-found':
        return const NotFoundException();
      case 'already-exists':
        return ConflictException(appL10n.thisRecordAlreadyExists);
      case 'failed-precondition':
        return UnknownException(
          error.message ?? appL10n.theDatabaseRejectedTheRequestFailed,
          error,
          stackTrace,
        );
      default:
        return UnknownException(
          error.message ?? appL10n.aDatabaseErrorOccurred(error.code),
          error,
          stackTrace,
        );
    }
  }
  if (error is TimeoutException) return const NetworkException();
  return UnknownException(null, error, stackTrace);
}

/// Human readable message for any error object.
String errorMessageOf(Object? error) {
  if (error == null) return appL10n.unknownError;
  return mapToAppException(error).message;
}
