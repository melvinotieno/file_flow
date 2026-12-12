import 'package:flutter/foundation.dart';

/// Scheduling constraints evaluated by the OS before executing a transfer.
@immutable
class TransferConstraints {
  const TransferConstraints({
    this.requiresWifi = false,
    this.requiresCharging = false,
    this.requiresBatteryNotLow = false,
    this.requiresStorageNotLow = false,
  });

  /// Require an unmetered (Wi-Fi) network connection.
  final bool requiresWifi;

  /// Require the device to be plugged in / charging.
  final bool requiresCharging;

  /// Require the device battery level not to be low.
  final bool requiresBatteryNotLow;

  /// Require available device storage not to be low.
  final bool requiresStorageNotLow;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TransferConstraints &&
        other.requiresWifi == requiresWifi &&
        other.requiresCharging == requiresCharging &&
        other.requiresBatteryNotLow == requiresBatteryNotLow &&
        other.requiresStorageNotLow == requiresStorageNotLow;
  }

  @override
  int get hashCode => Object.hash(
    requiresWifi,
    requiresCharging,
    requiresBatteryNotLow,
    requiresStorageNotLow,
  );

  @override
  String toString() =>
      'TransferConstraints(requiresWifi: $requiresWifi, requiresCharging: $requiresCharging, '
      'requiresBatteryNotLow: $requiresBatteryNotLow, requiresStorageNotLow: $requiresStorageNotLow)';
}
