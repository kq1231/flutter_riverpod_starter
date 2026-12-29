import 'dart:async';
import 'dart:io';

/// A failure whose message can be shown to the user as it is.
class AppException implements Exception {
  const AppException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// The sentence to show for any failure. Add a line for each exception type
/// of your backend.
String errorText(Object error) => switch (error) {
  AppException(:final message) => message,
  SocketException() ||
  TimeoutException() => 'No connection. Check the internet and try again.',
  _ => 'Something went wrong. Please try again.',
};
