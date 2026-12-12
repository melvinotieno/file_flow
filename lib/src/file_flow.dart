import 'config/file_flow.dart';

/// Entry point for configuring, enqueueing, and observing background transfers.
class FileFlow {
  FileFlow._();

  static FileFlowConfig _config = const FileFlowConfig();

  /// Returns the current global [FileFlowConfig].
  static FileFlowConfig get config => _config;

  /// Updates the global [FileFlowConfig] used as defaults for future tasks.
  static void configure(FileFlowConfig config) {
    _config = config;
  }
}
