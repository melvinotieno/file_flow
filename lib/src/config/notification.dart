import 'package:flutter/foundation.dart';

/// Controls when an Android background transfer worker promotes itself to a
/// `dataSync` foreground service (enabling transfers longer than WorkManager's
/// 10-minute background execution window).
enum ForegroundMode {
  /// Never promote the worker to a foreground service.
  never,

  /// Promote automatically when expected transfer size reaches
  /// [AndroidNotificationConfig.foregroundThresholdBytes].
  auto,

  /// Always promote immediately when the transfer begins running.
  always,
}

/// Cross-platform notification settings for background file transfers.
@immutable
class NotificationConfig {
  const NotificationConfig({
    this.enabled = false,
    this.completedTitle,
    this.failedTitle,
    this.android = const AndroidNotificationConfig(),
  });

  /// Whether user-visible transfer notifications are enabled.
  ///
  /// On Android, even when `false`, transfers promoted to a foreground service
  /// via [AndroidNotificationConfig.foregroundMode] display the required
  /// ongoing system notification while running and clear it upon completion.
  final bool enabled;

  /// Optional custom notification title shown when a transfer completes.
  final String? completedTitle;

  /// Optional custom notification title shown when a transfer fails.
  final String? failedTitle;

  /// Android-specific notification channel, progress bar, action buttons, and
  /// `dataSync` foreground-service promotion settings.
  final AndroidNotificationConfig android;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NotificationConfig &&
        other.enabled == enabled &&
        other.completedTitle == completedTitle &&
        other.failedTitle == failedTitle &&
        other.android == android;
  }

  @override
  int get hashCode =>
      Object.hash(enabled, completedTitle, failedTitle, android);

  @override
  String toString() =>
      'NotificationConfig(enabled: $enabled, completedTitle: $completedTitle, '
      'failedTitle: $failedTitle, android: $android)';
}

/// Android-specific notification and `dataSync` foreground-service settings.
@immutable
class AndroidNotificationConfig {
  const AndroidNotificationConfig({
    this.channelId = 'file_flow',
    this.channelName = 'File Transfers',
    this.runningTitle,
    this.showProgress = true,
    this.showPauseAction = false,
    this.showCancelAction = true,
    this.foregroundMode = ForegroundMode.auto,
    this.foregroundThresholdBytes = defaultForegroundThresholdBytes,
  }) : assert(channelId != '', 'channelId cannot be empty'),
       assert(channelName != '', 'channelName cannot be empty'),
       assert(
         foregroundThresholdBytes >= 0,
         'foregroundThresholdBytes cannot be negative',
       );

  /// Default byte threshold (10 MB) for [ForegroundMode.auto].
  static const int defaultForegroundThresholdBytes = 10 * 1024 * 1024;

  /// Android notification channel ID (API 26+).
  final String channelId;

  /// Human-readable Android notification channel name (API 26+).
  final String channelName;

  /// Optional custom notification title while the transfer is running.
  final String? runningTitle;

  /// Whether to render a live progress bar on the running notification.
  final bool showProgress;

  /// Whether to include a native Pause action button on pausable transfers.
  final bool showPauseAction;

  /// Whether to include a native Cancel action button on running notifications.
  final bool showCancelAction;

  /// Controls when the Android WorkManager worker promotes itself to a
  /// `dataSync` foreground service.
  final ForegroundMode foregroundMode;

  /// Minimum expected transfer size in bytes before [ForegroundMode.auto]
  /// promotes the worker to a foreground service.
  final int foregroundThresholdBytes;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AndroidNotificationConfig &&
        other.channelId == channelId &&
        other.channelName == channelName &&
        other.runningTitle == runningTitle &&
        other.showProgress == showProgress &&
        other.showPauseAction == showPauseAction &&
        other.showCancelAction == showCancelAction &&
        other.foregroundMode == foregroundMode &&
        other.foregroundThresholdBytes == foregroundThresholdBytes;
  }

  @override
  int get hashCode => Object.hash(
    channelId,
    channelName,
    runningTitle,
    showProgress,
    showPauseAction,
    showCancelAction,
    foregroundMode,
    foregroundThresholdBytes,
  );

  @override
  String toString() =>
      'AndroidNotificationConfig(channelId: $channelId, '
      'channelName: $channelName, runningTitle: $runningTitle, '
      'showProgress: $showProgress, showPauseAction: $showPauseAction, '
      'showCancelAction: $showCancelAction, foregroundMode: $foregroundMode, '
      'foregroundThresholdBytes: $foregroundThresholdBytes)';
}
