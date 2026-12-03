
import 'package:flutter_test/flutter_test.dart';
import 'package:wisata_sumut/main.dart';

void main() {
  testWidgets('Aplikasi Wisata Sumatera Utara berjalan',
      (WidgetTester tester) async {
    await tester.pumpWidget(const AplikasiWisata());

    expect(find.text('Wisata Sumatera Utara'), findsOneWidget);
    expect(find.text('Wisata'), findsOneWidget);
    expect(find.text('Tentang'), findsOneWidget);
  });
}
