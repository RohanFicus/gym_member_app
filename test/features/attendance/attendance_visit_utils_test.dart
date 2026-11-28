import 'package:flutter_test/flutter_test.dart';
import 'package:gym_member_app/src/features/attendance/widgets/attendance_visit_utils.dart';

void main() {
  test('tryFromMap handles valid and malformed attendance rows safely', () {
    expect(AttendanceVisitInfo.tryFromMap({}), isNull);
    expect(
      AttendanceVisitInfo.tryFromMap({'check_in_at': 'bad-date'}),
      isNull,
    );

    final valid = AttendanceVisitInfo.tryFromMap({
      'id': '1',
      'check_in_at': '2026-06-10T10:00:00.000Z',
      'check_out_at': '2026-06-10T11:30:00.000Z',
    });
    expect(valid, isNotNull);
    expect(valid!.isActive, isFalse);
    expect(formatVisitDuration(valid.duration!), '1h 30m');
  });

  test('groupVisitsByDay skips malformed rows and sorts keys descending', () {
    final grouped = groupVisitsByDay([
      {'id': 'bad', 'check_in_at': ''},
      {'id': '1', 'check_in_at': '2026-06-09T09:00:00'},
      {'id': '2', 'check_in_at': '2026-06-10T09:00:00'},
    ]);

    expect(grouped.length, 2);
    expect(sortedDayKeys(grouped), ['2026-06-10', '2026-06-09']);
  });
}
