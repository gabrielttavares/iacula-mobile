import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:iacula_app/features/home_widget/home_widget_service.dart';
import 'package:iacula_app/features/liturgical/domain/liturgical_season.dart';
import 'package:iacula_app/features/notifications/domain/entities/last_delivered_card.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const homeWidgetChannel = MethodChannel('home_widget');
  final savedWidgetValues = <String, Object?>{};

  setUp(() {
    savedWidgetValues.clear();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(homeWidgetChannel, (call) async {
      if (call.method == 'saveWidgetData') {
        final arguments = call.arguments as Map<Object?, Object?>;
        savedWidgetValues[arguments['id']! as String] = arguments['data'];
      }
      return true;
    });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(homeWidgetChannel, null);
  });

  test('never sends null to widget storage when optional fields are missing',
      () async {
    final cardWithoutOptionalFields = LastDeliveredCard(
      quoteText: 'Jesus, eu confio em vós',
      theme: 'T',
      season: LiturgicalSeason.ordinary.name,
      deliveredAt: DateTime(2026, 12, 3, 8, 0),
    );

    await HomeWidgetService.instance.updateWidget(cardWithoutOptionalFields);

    expect(savedWidgetValues, containsPair('feast_name', ''));
    expect(savedWidgetValues, containsPair('reference_label', ''));
    expect(savedWidgetValues.values, isNot(contains(null)));
  });
}
