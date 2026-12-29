import 'package:flutter_test/flutter_test.dart';
import 'package:goldenflows/goldenflows.dart';

import '../../support/shop.dart';

void main() {
  flowTest(
    'keep_shopping',
    title: 'Cart: look around before paying',
    kind: FlowKind.happy,
    tags: ['payment'],
    (tester, flow) async {
      await const FakeShop(signedIn: true).open(flow, entry: 'Open the app');
      await flow.step('products');
      await flow.tap(find.text('Sourdough bread'), 'Sourdough bread');
      await flow.step('product');
      await flow.tap(find.text('Add to cart'), 'Add to cart');
      await flow.step('added_to_cart');
      await flow.tap(find.byTooltip('Back'), 'Back', description: 'Go back');
      await flow.step('products_with_cart');
      await flow.tap(find.byTooltip('Cart'), 'Cart', description: 'Tap the cart');
      await flow.step('cart');
    },
  );
}
