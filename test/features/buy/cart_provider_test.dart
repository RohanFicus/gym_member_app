import 'package:flutter_test/flutter_test.dart';
import 'package:gym_member_app/src/features/buy/cart_provider.dart';

void main() {
  test('CartNotifier adds, caps at stock, updates qty, and clears on gym switch', () {
    final notifier = CartNotifier();

    notifier.addProduct(
      gymId: 'gym-1',
      productId: 'prod-1',
      name: 'Whey',
      unitPrice: 1200,
      stockQty: 2,
      qty: 5,
    );

    expect(notifier.state.gymId, 'gym-1');
    expect(notifier.state.totalQty, 2);
    expect(notifier.state.subtotal, 2400);

    notifier.setQty('prod-1', 1);
    expect(notifier.state.totalQty, 1);

    notifier.syncGym('gym-2');
    expect(notifier.state.gymId, 'gym-2');
    expect(notifier.state.isEmpty, isTrue);
  });

  test('CartNotifier ignores out-of-stock products and removes zero qty', () {
    final notifier = CartNotifier();

    notifier.addProduct(
      gymId: 'gym-1',
      productId: 'out',
      name: 'Bar',
      unitPrice: 100,
      stockQty: 0,
    );
    expect(notifier.state.isEmpty, isTrue);

    notifier.addProduct(
      gymId: 'gym-1',
      productId: 'in',
      name: 'Creatine',
      unitPrice: 500,
      stockQty: 5,
    );
    notifier.setQty('in', 0);
    expect(notifier.state.isEmpty, isTrue);
  });
}
