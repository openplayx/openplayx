import 'dart:math';

/// Persistent retries use exponential backoff, with jitter to spread outages
/// across the library. Scheduling remains subject to the OS background budget.
class MetadataRetryPolicy {
  MetadataRetryPolicy({
    this.initialDelay = const Duration(seconds: 15),
    this.maxDelay = const Duration(minutes: 10),
    this.jitterRatio = 0.2,
    double Function()? random,
  }) : assert(initialDelay > Duration.zero),
       assert(maxDelay >= initialDelay),
       assert(jitterRatio >= 0 && jitterRatio < 1),
       _random = random ?? Random().nextDouble;

  final Duration initialDelay, maxDelay;
  final double jitterRatio;
  final double Function() _random;

  static const transientCodes = {
    'networkUnavailable',
    'timeout',
    'rateLimited',
    'conflict',
    'cancelled',
    'metadataFailed',
  };

  /// [previousAttempts] excludes the failure being scheduled now. Once at
  /// the ceiling, retries continue indefinitely at 80–100% of that ceiling.
  Duration delay(int previousAttempts) {
    var micros = initialDelay.inMicroseconds;
    final maximum = maxDelay.inMicroseconds;
    for (var i = 0; i < previousAttempts && micros < maximum; i++) {
      micros = min(maximum, micros * 2);
    }
    return Duration(
      microseconds: max(1, (micros * (1 - jitterRatio * _random())).round()),
    );
  }
}
