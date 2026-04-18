import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';

import '../../config/env_config.dart';

/// It validates the server certificate's SHA-256 fingerprint against
/// the trusted list defined in [EnvConfig.certificateFingerprints].
void setupSslPinning(Dio dio) {
  // SSL pinning only applies to real device builds, not debug proxies.
  // You may want to skip pinning in dev if you use Charles/Proxyman.
  if (EnvConfig.skipSslPinning) return;

  (dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
    final client = HttpClient();

    client.badCertificateCallback = (
      X509Certificate cert,
      String host,
      int port,
    ) {
      return _isCertificateTrusted(cert);
    };

    return client;
  };
}

bool _isCertificateTrusted(X509Certificate cert) {
  try {
    // Compute SHA-256 of the DER-encoded certificate bytes
    final digest = sha256.convert(cert.der);
    final fingerprint = 'sha256/${base64.encode(digest.bytes)}';

    final trusted = EnvConfig.certificateFingerprints.contains(fingerprint);

    if (!trusted) {
      debugPrint('🔒 SSL Pinning FAILED. Server fingerprint: $fingerprint');
    }

    return trusted;
  } catch (e) {
    debugPrint('🔒 SSL Pinning error: $e');
    return false;
  }
}
