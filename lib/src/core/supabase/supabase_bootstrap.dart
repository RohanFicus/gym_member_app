import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseBootstrap {
  static const _url = String.fromEnvironment('SUPABASE_URL');
  static const _anonKey = String.fromEnvironment('SUPABASE_ANON_KEY');

  static Future<void> initialize() async {
    final url = sanitizeEnvValue(_url);
    final anonKey = sanitizeEnvValue(_anonKey);
    if (url.isEmpty || anonKey.isEmpty) {
      throw StateError(
        'Missing SUPABASE_URL or SUPABASE_ANON_KEY. Pass with --dart-define.',
      );
    }
    await Supabase.initialize(url: normalizeSupabaseUrl(url), anonKey: anonKey);
  }

  /// Trims whitespace and strips accidental matching surrounding quotes.
  static String sanitizeEnvValue(String raw) {
    var value = raw.trim();
    if (value.length >= 2 &&
        ((value.startsWith('"') && value.endsWith('"')) ||
            (value.startsWith("'") && value.endsWith("'")))) {
      value = value.substring(1, value.length - 1).trim();
    }
    return value;
  }

  static String normalizeSupabaseUrl(String rawUrl) {
    final parsed = Uri.tryParse(sanitizeEnvValue(rawUrl));
    if (parsed == null || parsed.scheme.isEmpty || parsed.host.isEmpty) {
      throw StateError(
        'Invalid SUPABASE_URL. Use your project URL like https://<project-ref>.supabase.co',
      );
    }

    // Supabase client expects project base URL, not REST path (/rest/v1).
    return Uri(
      scheme: parsed.scheme,
      host: parsed.host,
      port: parsed.hasPort ? parsed.port : null,
    ).toString();
  }
}
