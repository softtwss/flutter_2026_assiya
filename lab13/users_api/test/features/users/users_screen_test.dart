import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:users_api/features/settings/settings_model.dart';
import 'package:users_api/features/users/users_model.dart';
import 'package:users_api/features/users/users_screen.dart';

import '../../fakes/fake_user_repository.dart';

class FakeSettingsModel extends ChangeNotifier implements SettingsModel {
  @override
  bool dark = false;

  @override
  String? city;

  @override
  Future<void> setDark(bool value) async {
    dark = value;
    notifyListeners();
  }

  @override
  Future<void> setCity(String? value) async {
    city = value;
    notifyListeners();
  }
}

void main() {
  testWidgets('Shows no connection error and Retry button', (tester) async {
    const delay = Duration(milliseconds: 100);

    final model = UsersModel(FakeUserRepository(fail: true, delay: delay));

    final settings = FakeSettingsModel();

    addTearDown(model.dispose);
    addTearDown(settings.dispose);

    final initialLoad = model.load();

    await tester.pump(delay);
    await initialLoad;

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<UsersModel>.value(value: model),
          ChangeNotifierProvider<SettingsModel>.value(value: settings),
        ],
        child: const MaterialApp(home: UsersScreen()),
      ),
    );

    expect(find.text('No connection'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pump(delay);
    await tester.pumpAndSettle();

    expect(find.text('No connection'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
  });
}
