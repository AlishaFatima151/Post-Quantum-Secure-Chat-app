import 'package:flutter_test/flutter_test.dart';
import 'package:post_quantum_chat/main.dart';

void main() {
  testWidgets('App loads', (WidgetTester tester) async {
    await tester.pumpWidget(const QuantumCoreApp());
  });
}
