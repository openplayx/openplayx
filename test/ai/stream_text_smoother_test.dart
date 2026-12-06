import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/presentation/assistant/adapters/stream_text_smoother.dart';

void main() {
  testWidgets('tokens are batched into complete lines with a bounded tail', (
    tester,
  ) async {
    var changes = 0;
    final smoother = StreamTextSmoother(() => changes++);
    expect(smoother.view('a', 'First', live: true), '');
    await tester.pump(const Duration(milliseconds: 60));
    const text = 'First line.\nSecond line.\nPartial';
    expect(smoother.view('a', text, live: true), '');
    await tester.pump(const Duration(milliseconds: 60));
    expect(smoother.view('a', text, live: true), 'First line.\nSecond line.\n');
    expect(changes, 1);
    await tester.pump(
      StreamTextSmoother.maxWait - StreamTextSmoother.batchDelay,
    );
    expect(smoother.view('a', text, live: true), text);
    expect(changes, 2);
    smoother.dispose();
  });

  testWidgets('short replies have a deadline even while tokens keep arriving', (
    tester,
  ) async {
    var changes = 0;
    final smoother = StreamTextSmoother(() => changes++);
    smoother.view('a', '你', live: true);
    await tester.pump(const Duration(milliseconds: 100));
    smoother.view('a', '你好', live: true);
    await tester.pump(const Duration(milliseconds: 20));
    expect(changes, 0);
    smoother.view('a', '你好😀', live: true);
    await tester.pump(const Duration(milliseconds: 100));
    expect(smoother.view('a', '你好😀', live: true), '你好😀');
    expect(changes, 1);
    smoother.dispose();
  });

  testWidgets('a wrapped line without newlines is released as a batch', (
    tester,
  ) async {
    final smoother = StreamTextSmoother(() {});
    final text = '中' * 40;
    expect(smoother.view('a', text, live: true), '');
    await tester.pump(StreamTextSmoother.batchDelay);
    expect(smoother.view('a', text, live: true), text);
    smoother.dispose();
  });

  testWidgets('history and replies reopened mid-stream appear immediately', (
    tester,
  ) async {
    final smoother = StreamTextSmoother(() {});
    expect(smoother.view('h', 'old reply', live: false), 'old reply');
    final text = 'x' * (StreamTextSmoother.replayLimit + 1);
    expect(smoother.view('l', text, live: true), text);
    expect(smoother.revealing('h') || smoother.revealing('l'), false);
    smoother.dispose();
  });

  testWidgets('completion flushes the tail and reset cancels pending batches', (
    tester,
  ) async {
    var changes = 0;
    final smoother = StreamTextSmoother(() => changes++);
    const text = '你好😀世界😀';
    smoother.view('a', text, live: true);
    expect(smoother.view('a', text, live: false), text);
    expect(smoother.revealing('a'), false);
    smoother.view('b', 'pending', live: true);
    smoother.reset();
    await tester.pump(StreamTextSmoother.maxWait);
    expect(changes, 0);
    smoother.view('c', 'pending', live: true);
    smoother.dispose();
    await tester.pump(StreamTextSmoother.maxWait);
    expect(changes, 0);
  });
}
