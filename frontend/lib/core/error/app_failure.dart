sealed class AppFailure {
  const AppFailure();

  String get message;

  @override
  String toString() => message;
}

// Network
//
class NetworkFailure<ErrorT> extends AppFailure {
  const NetworkFailure({
    required this.model,
  });

  final ErrorT model;

  @override
  String get message => model.toString();
}

class EmptyResponseFailure extends AppFailure {
  const EmptyResponseFailure({this.message = 'EmptyResponseFailure'});

  @override
  final String message;
}

// Other
//
class CustomFailure extends AppFailure {
  const CustomFailure({
    required this.message,
  });

  @override
  final String message;
}

class UnhandledFailure extends AppFailure {
  const UnhandledFailure({
    required this.error,
    required this.stackTrace,
  });

  final Object? error;
  final StackTrace? stackTrace;

  @override
  String get message => error.toString();
}

class NoConnectionFailure extends AppFailure {
  const NoConnectionFailure();

  @override
  String get message => 'NoConnectionFailure';
}

class ParseFailure extends AppFailure {
  const ParseFailure({this.message = 'ParseFailure'});

  @override
  final String message;
}

class LocalStorageFailure extends AppFailure {
  const LocalStorageFailure();

  @override
  String get message => 'LocalStorageFailure';
}
