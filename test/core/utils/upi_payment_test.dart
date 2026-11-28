import 'package:flutter_test/flutter_test.dart';
import 'package:gym_member_app/src/core/utils/upi_payment.dart';

void main() {
  test('buildUri formats parameters and encodes note', () {
    final uri = Uri.parse(
      UpiPayment.buildUri(
        upiId: ' gym@upi ',
        payeeName: ' Iron Gym ',
        amount: 499.5,
        note: 'Shop order #1',
      ),
    );

    expect(uri.scheme, 'upi');
    expect(uri.host, 'pay');
    expect(uri.queryParameters['pa'], 'gym@upi');
    expect(uri.queryParameters['pn'], 'Iron Gym');
    expect(uri.queryParameters['am'], '499.50');
    expect(uri.queryParameters['cu'], 'INR');
    expect(uri.queryParameters['tn'], 'Shop order #1');
  });

  test('buildUri omits empty note', () {
    final uri = Uri.parse(
      UpiPayment.buildUri(
        upiId: 'gym@upi',
        payeeName: 'Iron Gym',
        amount: 100,
        note: '   ',
      ),
    );

    expect(uri.queryParameters.containsKey('tn'), isFalse);
  });
}
