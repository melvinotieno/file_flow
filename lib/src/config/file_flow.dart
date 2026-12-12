import 'package:flutter/foundation.dart';

import 'constraints.dart';
import 'notification.dart';
import 'request.dart';

/// Base storage directory where task files are saved or read from.
enum StorageDirectory {
  /// App-specific cache directory (`Context.cacheDir` / `NSCachesDirectory`).
  applicationCache,

  /// App-specific documents directory (`filesDir` / `NSDocumentDirectory`).
  applicationDocuments,

  /// App-specific support directory (`filesDir` / `NSApplicationSupportDirectory`).
  applicationSupport,

  /// Temporary directory (`cacheDir` / `NSTemporaryDirectory`).
  temporary,

  /// Downloads directory (Android MediaStore Downloads on API 29+ or the
  /// public Downloads directory on earlier versions; app's Documents/Downloads
  /// directory on iOS).
  downloads,
}

/// Strategy used when a download destination file already exists.
enum FileConflictStrategy {
  /// Replaces the existing file with the newly downloaded file.
  overwrite,

  /// Generates a unique filename (e.g. `report (1).pdf`) alongside the existing file.
  rename,

  /// Fails the task with a filesystem error.
  fail,

  /// Skips downloading/writing and completes with the existing file path.
  skip,
}

/// Global configuration for file transfers.
@immutable
class FileFlowConfig {
  const FileFlowConfig({
    this.request = const RequestConfig(),
    this.constraints = const TransferConstraints(),
    this.notification = const NotificationConfig(),
    this.baseDirectory = StorageDirectory.applicationDocuments,
    this.conflictStrategy = FileConflictStrategy.overwrite,
    this.defaultGroup = 'default',
  }) : assert(defaultGroup != '', 'defaultGroup cannot be empty');

  /// Default HTTP request configuration applied to tasks.
  final RequestConfig request;

  /// Default OS scheduling constraints applied to tasks.
  final TransferConstraints constraints;

  /// Default notification and foreground-service configuration applied to tasks.
  final NotificationConfig notification;

  /// Default base storage directory used when a task does not specify one.
  final StorageDirectory baseDirectory;

  /// Default strategy when a download destination file already exists.
  final FileConflictStrategy conflictStrategy;

  /// The default group name tasks belong to when none is specified.
  final String defaultGroup;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FileFlowConfig &&
        other.request == request &&
        other.constraints == constraints &&
        other.notification == notification &&
        other.baseDirectory == baseDirectory &&
        other.conflictStrategy == conflictStrategy &&
        other.defaultGroup == defaultGroup;
  }

  @override
  int get hashCode => Object.hash(
    request,
    constraints,
    notification,
    baseDirectory,
    conflictStrategy,
    defaultGroup,
  );

  @override
  String toString() =>
      'FileFlowConfig(request: $request, constraints: $constraints, '
      'notification: $notification, baseDirectory: $baseDirectory, '
      'conflictStrategy: $conflictStrategy, defaultGroup: $defaultGroup)';
}
