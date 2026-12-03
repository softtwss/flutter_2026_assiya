import '../../../core/api/api_exception.dart';
import '../user.dart';
import '../user_repository.dart';

class FakeUserRepository implements UserRepository {
  FakeUserRepository({this.fail = false, this.delay = Duration.zero});

  final bool fail;
  final Duration delay;

  final List<User> _users = [
    _makeUser(1, 'Alice Johnson', 'Almaty'),
    _makeUser(2, 'Bob Smith', 'Astana'),
  ];

  static User _makeUser(int id, String name, String city) {
    return User.fromJson({
      'id': id,
      'name': name,
      'username': 'user$id',
      'email': 'user$id@example.com',
      'phone': '1234567890',
      'website': 'example.com',
      'address': {
        'street': 'Main Street',
        'suite': 'Apt. 1',
        'city': city,
        'zipcode': '050000',
        'geo': {'lat': '-37.3159', 'lng': '81.1496'},
      },
      'company': {
        'name': 'Demo Company',
        'catchPhrase': 'Test company',
        'bs': 'testing',
      },
    });
  }

  Future<void> _check() async {
    if (delay != Duration.zero) {
      await Future<void>.delayed(delay);
    }

    if (fail) {
      throw const NoConnectionException();
    }
  }

  @override
  Future<UsersResult> getAll() async {
    await _check();

    return (items: List<User>.of(_users), fromCache: false);
  }

  @override
  Future<User> getById(int id) async {
    await _check();

    for (final user in _users) {
      if (user.id == id) return user;
    }

    throw const NotFoundException();
  }

  @override
  Future<User> create(User draft) async {
    await _check();

    _users.add(draft);
    return draft;
  }
}
