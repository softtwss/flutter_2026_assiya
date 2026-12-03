import 'package:flutter_test/flutter_test.dart';
import 'package:users_api/core/api/api_exception.dart';
import 'package:users_api/features/users/users_model.dart';

import '../../fakes/fake_user_repository.dart';

void main() {
  test('UsersModel loads two users successfully', () async {
    final model = UsersModel(FakeUserRepository());
    addTearDown(model.dispose);

    await model.load();

    expect(model.items.length, 2);
    expect(model.loading, isFalse);
    expect(model.error, isNull);
    expect(model.fromCache, isFalse);
  });

  test('UsersModel handles connection failure', () async {
    final model = UsersModel(FakeUserRepository(fail: true));
    addTearDown(model.dispose);

    await model.load();

    expect(model.items, isEmpty);
    expect(model.loading, isFalse);
    expect(model.error, isA<NoConnectionException>());
  });
}
