import 'package:flutter_test/flutter_test.dart';
import 'package:gym_member_app/src/features/attendance/attendance_qr.dart';

void main() {
  const gymId = '550e8400-e29b-41d4-a716-446655440000';

  test('parses QR payload string', () {
    final payload = attendanceQrPayload(gymId);
    expect(gymIdFromAttendanceQr(payload), gymId);
    expect(gymIdFromCheckInInput('  $payload  '), gymId);
    expect(checkInQrPayloadFromInput(payload), payload);
  });

  test('parses gymmember checkin deep link and normalizes to QR payload', () {
    final link = attendanceCheckInDeepLink(gymId);
    final uri = Uri.parse(link);
    expect(gymIdFromCheckInDeepLink(uri), gymId);
    expect(gymIdFromCheckInInput(link), gymId);
    expect(checkInQrPayloadFromInput(link), attendanceQrPayload(gymId));
  });

  test('rejects invalid payloads and wrong deep link schemes/hosts', () {
    expect(gymIdFromAttendanceQr('gym_checkin:   '), isNull);
    expect(gymIdFromAttendanceQr('other:123'), isNull);
    expect(gymIdFromCheckInDeepLink(Uri.parse('https://example.com?gymId=$gymId')), isNull);
    expect(gymIdFromCheckInDeepLink(Uri.parse('gymmember://other?gymId=$gymId')), isNull);
    expect(checkInQrPayloadFromInput('invalid'), isNull);
  });
}
