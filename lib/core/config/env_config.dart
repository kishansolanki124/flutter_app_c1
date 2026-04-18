enum Environment { development, uat, production }

class EnvConfig {
  static Environment _environment = Environment.development;

  static void setEnvironment(Environment env) {
    _environment = env;
  }

  static Environment get currentEnvironment => _environment;

  static String get baseUrl {
    switch (_environment) {
      case Environment.development:
        return 'https://dev-api.evcharging.com/v1';
      case Environment.uat:
        return 'https://uat-api.evcharging.com/v1';
      case Environment.production:
        return 'https://api.evcharging.com/v1';
    }
  }

  static String get appName {
    switch (_environment) {
      case Environment.development:
        return 'EV Charging [DEV]';
      case Environment.uat:
        return 'EV Charging [UAT]';
      case Environment.production:
        return 'EV Charging';
    }
  }

  static bool get isDebugMode => _environment != Environment.production;

  // Set to true in dev if you use a proxy tool like Charles or Proxyman.
  // Always false in UAT and production.
  static bool get skipSslPinning {
    switch (_environment) {
      case Environment.development:
        return true; // ← flip to false once you have your real cert fingerprint
      case Environment.uat:
        return false;
      case Environment.production:
        return false;
    }
  }

  /// How to get your fingerprint:
  /// openssl s_client -connect your-api-domain.com:443 | \
  ///   openssl x509 -pubkey -noout | \
  ///   openssl pkey -pubin -outform DER | \
  ///   openssl dgst -sha256 -binary | \
  ///   openssl base64
  static List<String> get certificateFingerprints {
    switch (_environment) {
      case Environment.development:
        return ['sha256/REPLACE_WITH_DEV_CERT_SHA256_BASE64='];
      case Environment.uat:
        return ['sha256/REPLACE_WITH_UAT_CERT_SHA256_BASE64='];
      case Environment.production:
        return [
          'sha256/REPLACE_WITH_PROD_PRIMARY_CERT_SHA256_BASE64=',
          'sha256/REPLACE_WITH_PROD_BACKUP_CERT_SHA256_BASE64=',
          // backup pin
        ];
    }
  }

  static Duration get connectTimeout => const Duration(seconds: 30);
  static Duration get receiveTimeout => const Duration(seconds: 30);
}