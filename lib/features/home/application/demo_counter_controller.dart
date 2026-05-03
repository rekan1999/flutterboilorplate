import 'package:flutter_riverpod/flutter_riverpod.dart';

final demoCounterProvider = NotifierProvider<DemoCounterController, int>(
  DemoCounterController.new,
);

class DemoCounterController extends Notifier<int> {
  @override
  int build() => 0;

  void increment() => state++;

  void decrement() => state--;

  void reset() => state = 0;
}
