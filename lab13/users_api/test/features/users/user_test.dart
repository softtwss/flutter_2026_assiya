import 'package:flutter_test/flutter_test.dart';
import 'package:users_api/features/users/user.dart';

Map<String, dynamic> userJson() => {
  'id': 1,
  'name': 'Leanne Graham',
  'username': 'Bret',
  'email': 'Sincere@april.biz',
  'phone': '1-770-736-8031',
  'website': 'hildegard.org',
  'address': {
    'street': 'Kulas Light',
    'suite': 'Apt. 556',
    'city': 'Gwenborough',
    'zipcode': '92998-3874',
    'geo': {'lat': '-37.3159', 'lng': '81.1496'},
  },
  'company': {
    'name': 'Romaguera-Crona',
    'catchPhrase': 'Multi-layered client-server',
    'bs': 'harness real-time e-markets',
  },
};

void main() {
  test('User.fromJson parses valid JSON', () {
    final user = User.fromJson(userJson());

    expect(user.id, 1);
    expect(user.name, 'Leanne Graham');
    expect(user.address.city, 'Gwenborough');
    expect(user.address.geo.lat, -37.3159);
    expect(user.address.geo.lat, isA<double>());
  });

  test('User.fromJson rejects a String id', () {
    final json = userJson();
    json['id'] = '1';

    expect(() => User.fromJson(json), throwsA(isA<TypeError>()));
  });
}
