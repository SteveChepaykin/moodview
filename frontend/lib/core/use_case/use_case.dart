import 'package:frontend/core/error/app_failure.dart';
import 'package:frontend/core/use_case/base_use_case.dart';

abstract class UseCase<T, P> extends BaseUseCase<T, P, AppFailure> {
  const UseCase();

  @override
  AppFailure convertError(Object error, StackTrace stackTrace) {

    AppFailure convertedError = UnhandledFailure(
      error: error,
      stackTrace: stackTrace,
    );

    if (error is AppFailure) {
      convertedError = error;
    }

    return convertedError;
  }
}

abstract class SyncUseCase<T, P> extends BaseSyncUseCase<T, P, AppFailure> {
  const SyncUseCase();

  @override
  AppFailure convertError(Object error, StackTrace stackTrace) {

    AppFailure convertedError = UnhandledFailure(
      error: error,
      stackTrace: stackTrace,
    );

    if (error is AppFailure) {
      convertedError = error;
    }

    return convertedError;
  }
}

abstract class StreamUseCase<T, P> extends BaseStreamUseCase<T, AppFailure, P> {
  const StreamUseCase();

  @override
  AppFailure convertError(Object error, StackTrace stackTrace) {
    AppFailure convertedError = UnhandledFailure(
      error: error,
      stackTrace: stackTrace,
    );

    if (error is AppFailure) {
      convertedError = error;
    }

    return convertedError;
  }
}

class EmptyUseCaseParams {
  const EmptyUseCaseParams();
}
