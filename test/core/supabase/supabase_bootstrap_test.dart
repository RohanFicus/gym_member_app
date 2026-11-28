import 'package:flutter_test/flutter_test.dart';
import 'package:gym_member_app/src/core/supabase/supabase_bootstrap.dart';

void main() {
  group('SupabaseBootstrap.sanitizeEnvValue', () {
    test('trims whitespace and newlines', () {
      expect(SupabaseBootstrap.sanitizeEnvValue('  abc123 \n '), 'abc123');
    });

    test('strips accidental matching quotes', () {
      expect(SupabaseBootstrap.sanitizeEnvValue('"eyJhbGciOi"'), 'eyJhbGciOi');
      expect(SupabaseBootstrap.sanitizeEnvValue("'https://example.supabase.co'"), 'https://example.supabase.co');
    });

    test('preserves unmatched quote or clean value', () {
      expect(SupabaseBootstrap.sanitizeEnvValue('abc'), 'abc');
      expect(SupabaseBootstrap.sanitizeEnvValue('"abc'), '"abc');
    });
  });

  group('SupabaseBootstrap.normalizeSupabaseUrl', () {
    test('strips path and whitespace/quotes from project URL', () {
      expect(
        SupabaseBootstrap.normalizeSupabaseUrl(' "https://demo.supabase.co/rest/v1" '),
        'https://demo.supabase.co',
      );
    });

    test('throws StateError on invalid URL', () {
      expect(
        () => SupabaseBootstrap.normalizeSupabaseUrl('not-a-url'),
        throwsStateError,
      );
    });
  });
}
