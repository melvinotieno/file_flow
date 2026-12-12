import 'package:flutter/foundation.dart';

/// Configuration for HTTP requests.
@immutable
class RequestConfig {
  const RequestConfig({
    this.timeout = 60,
    this.retries = 0,
    this.headers = const {},
    this.proxy,
  }) : assert(timeout > 0, 'timeout must be greater than 0'),
       assert(retries >= 0, 'retries must be greater than or equal to 0');

  /// Request timeout in seconds.
  final int timeout;

  /// Number of retry attempts on retryable failures.
  final int retries;

  /// HTTP headers added to every request.
  ///
  /// Per-task headers are merged on top of these.
  final Map<String, String> headers;

  /// Optional proxy server configuration.
  final ProxyConfig? proxy;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is RequestConfig &&
        other.timeout == timeout &&
        other.retries == retries &&
        mapEquals(other.headers, headers) &&
        other.proxy == proxy;
  }

  @override
  int get hashCode => Object.hash(
    timeout,
    retries,
    Object.hashAllUnordered(headers.entries),
    proxy,
  );

  @override
  String toString() =>
      'RequestConfig(timeout: $timeout, retries: $retries, headers: $headers, proxy: $proxy)';
}

/// Proxy server configuration.
@immutable
class ProxyConfig {
  const ProxyConfig({required this.address, required this.port})
    : assert(address != '', 'address cannot be empty'),
      assert(port > 0 && port <= 65535, 'port must be between 1 and 65535');

  /// Hostname or IP address of the proxy server.
  final String address;

  /// Port of the proxy server.
  final int port;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProxyConfig &&
        other.address == address &&
        other.port == port;
  }

  @override
  int get hashCode => Object.hash(address, port);

  @override
  String toString() => 'ProxyConfig(address: $address, port: $port)';
}
