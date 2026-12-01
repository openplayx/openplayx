import 'dart:isolate';

import 'package:sqlite3/sqlite3.dart';

import 'library_database.dart';

/// A storage boundary injected by the capability layer. Implementations own
/// their SQLite connections; repositories cannot import library orchestration.
abstract interface class LibraryWorkExecutor {
  Future<Object?> request(String operation, Map<String, Object?> arguments);
  void close();
}

/// A write operation: a static or top-level function, so it carries no
/// captured state and can cross to the writer isolate. Everything it needs
/// comes from [LibraryWriteScope] and its sendable [arguments].
typedef LibraryWrite<A, R> = R Function(LibraryWriteScope scope, A arguments);

/// The single writer of `library.sqlite3` in this engine.
///
/// SQLite lets one connection write at a time; several writing connections
/// in one engine only take turns on the file lock and fail with `database is
/// locked` when a turn takes too long. Every library write therefore goes
/// through one writer connection, in order.
abstract interface class LibraryWriter {
  /// Runs [operation] in one write transaction on the writer connection and
  /// returns its result. [arguments] and the result must be sendable.
  /// Without [transaction] it runs as is, for statements such as VACUUM
  /// that cannot run inside one.
  Future<R> write<A, R>(
    LibraryWrite<A, R> operation,
    A arguments, {
    bool transaction = true,
  });
}

/// Write operations made of plain statements with sendable parameters.
abstract final class LibraryStatements {
  static void execute(
    LibraryWriteScope scope,
    (String sql, List<Object?> parameters) statement,
  ) => scope.library.execute(statement.$1, statement.$2);

  static void all(
    LibraryWriteScope scope,
    List<(String sql, List<Object?> parameters)> statements,
  ) {
    for (final (sql, parameters) in statements) {
      scope.library.execute(sql, parameters);
    }
  }
}

/// What a write operation may use, bound to the writer connection.
class LibraryWriteScope {
  LibraryWriteScope(this.library, [this._configuration]);

  /// `library.sqlite3` of the writer.
  final Database library;
  final Database? _configuration;

  /// `configuration.sqlite3` of the writer, when it has one.
  Database get configuration =>
      _configuration ??
      (throw StateError('No configuration for these library writes'));
  final _services = <Type, Object>{};

  /// Makes [service], bound to these connections, available to operations.
  void register<T extends Object>(T service) => _services[T] = service;

  T get<T extends Object>() =>
      _services[T] as T? ??
      (throw StateError('$T is not available to library writes'));
}

/// Runs writes on the caller's own connection: the writer isolate itself,
/// and in-memory libraries (tests, previews) that cannot share a connection.
class InlineLibraryWriter implements LibraryWriter {
  InlineLibraryWriter(this.scope);

  /// Writes to [library] itself, for stores given only a connection.
  InlineLibraryWriter.of(Database library) : scope = LibraryWriteScope(library);
  final LibraryWriteScope scope;
  static int _running = 0;

  /// Whether an inline writer of this isolate is running an operation.
  static bool get active => _running > 0;

  @override
  Future<R> write<A, R>(
    LibraryWrite<A, R> operation,
    A arguments, {
    bool transaction = true,
  }) async {
    assert(_sendable(operation, arguments));
    return runDynamic(operation, arguments, transaction: transaction) as R;
  }

  /// Runs an operation, possibly received from another isolate whose type
  /// arguments are not known here.
  Object? runDynamic(
    Function operation,
    Object? arguments, {
    bool transaction = true,
  }) {
    _running++;
    try {
      Object? run() => Function.apply(operation, [scope, arguments]);
      return transaction
          ? LibraryDatabase.transaction(scope.library, run)
          : run();
    } finally {
      _running--;
    }
  }

  /// In debug builds, fails here what would fail only on the writer isolate:
  /// an operation that captures state, or arguments that cannot be sent.
  static bool _sendable(Object operation, Object? arguments) {
    final port = RawReceivePort();
    try {
      port.sendPort.send([operation, arguments]);
      return true;
    } finally {
      port.close();
    }
  }
}
