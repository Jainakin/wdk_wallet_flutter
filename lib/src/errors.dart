/// Thrown when a wallet account or protocol method that requires a
/// chain-specific implementation has not been overridden.
///
/// Subclasses should override every method they intend to support;
/// calling an unimplemented method will throw this error with the
/// name of the missing method.
class NotImplementedError extends Error {
  /// Creates a [NotImplementedError] for the given [methodName].
  NotImplementedError(this.methodName);

  /// The name of the method that was called but not implemented.
  final String methodName;

  @override
  String toString() => "Method '$methodName' must be implemented.";
}

/// General-purpose error for WDK wallet operations.
///
/// Implementations throw [WdkError] to signal failures such as
/// network errors, invalid state, or chain-specific RPC failures.
class WdkError extends Error {
  /// Creates a [WdkError] with a human-readable [message].
  WdkError(this.message);

  /// A human-readable description of the error.
  final String message;

  @override
  String toString() => 'WdkError: $message';
}
