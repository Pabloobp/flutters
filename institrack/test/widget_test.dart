import 'package:flutter_test/flutter_test.dart';
import 'package:institrack/main.dart';

void main() {
  testWidgets('InstiTrack app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const InstiTrackApp(isLoggedIn: false));
    expect(find.text('InstiTrack'), findsWidgets);
  });
}
