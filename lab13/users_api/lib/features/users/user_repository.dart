import '../../core/api/api_client.dart';
import '../../core/api/api_exception.dart';
import 'user.dart';
import 'users_cache.dart';

typedef UsersResult = ({List<User> items, bool fromCache});

abstract interface class UserRepository {
  Future<UsersResult> getAll();

  Future<User> getById(int id);

  Future<User> create(User draft);
}

class HttpUserRepository implements UserRepository {
  HttpUserRepository(this._api);

  final ApiClient _api;
  final UsersCache _cache = UsersCache();

  User _parseUser(dynamic data) {
    try {
      final json = data as Map<String, dynamic>;

      final address = json['address'] as Map<String, dynamic>;

      final geo = address['geo'] as Map<String, dynamic>;

      if (geo['lat'] is! String) {
        throw const BadResponseException('users: lat is not a String');
      }

      return User.fromJson(json);
    } on TypeError {
      throw const BadResponseException('Invalid users data');
    } on FormatException {
      throw const BadResponseException('Invalid users format');
    }
  }

  Future<List<User>> _fetch() async {
    final data = await _api.get('/users');

    if (data is! List) {
      throw const BadResponseException('Expected a list of users');
    }

    return data.map(_parseUser).toList();
  }

  @override
  Future<UsersResult> getAll() async {
    try {
      final fresh = await _fetch();

      await _cache.save(fresh);

      return (items: fresh, fromCache: false);
    } on NoConnectionException {
      final saved = await _cache.load();

      if (saved == null) rethrow;

      return (items: saved, fromCache: true);
    }
  }

  @override
  Future<User> getById(int id) async {
    final data = await _api.get('/users/$id');

    return _parseUser(data);
  }

  @override
  Future<User> create(User draft) async {
    final data = await _api.post('/users', draft.toJson());

    return _parseUser(data);
  }
}
