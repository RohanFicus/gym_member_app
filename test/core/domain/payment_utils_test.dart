import 'package:flutter_test/flutter_test.dart';
import 'package:gym_member_app/src/core/domain/payment_utils.dart';

void main() {
  group('pendingAmount', () {
    test('returns remaining balance when underpaid', () {
      expect(pendingAmount(planPrice: 1500, amountPaid: 500), 1000);
    });

    test('clamps to zero when overpaid', () {
      expect(pendingAmount(planPrice: 1500, amountPaid: 2000), 0);
    });
  });

  group('renewalDaysLeft', () {
    final now = DateTime(2026, 6, 10, 12, 0);

    test('returns null for null or invalid date', () {
      expect(renewalDaysLeft(null, now: now), isNull);
      expect(renewalDaysLeft('not-a-date', now: now), isNull);
    });

    test('clamps past dates to zero', () {
      expect(renewalDaysLeft('2026-06-01T12:00:00', now: now), 0);
    });

    test('computes days left for future dates', () {
      expect(renewalDaysLeft('2026-06-20T12:00:00', now: now), 10);
    });
  });

  group('isPaymentDue', () {
    test('detects due and partial case-insensitively', () {
      expect(isPaymentDue('DUE'), isTrue);
      expect(isPaymentDue('partial'), isTrue);
      expect(isPaymentDue('paid'), isFalse);
    });
  });
}
